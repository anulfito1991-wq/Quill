#!/usr/bin/env bash
# Quill App Store screenshot generator.
#
# Boots two simulators (iPhone 16 Pro Max @ 6.9", iPad Pro 13"), installs the
# Quill app, launches it in each of three demo states (home, game, paywall),
# and captures a screenshot per state per device.
#
# Output: build/screenshots/<device>/<state>.png
#
# Requires: Xcode command line tools. Run from repo root.
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_ROOT"

BUNDLE_ID="com.anulfito.quill"
OUT_DIR="$PROJECT_ROOT/build/screenshots"
mkdir -p "$OUT_DIR"

# Pick the most recent iOS runtime installed.
RUNTIME=$(xcrun simctl list runtimes --json \
  | python3 -c "import json,sys; r=[x for x in json.load(sys.stdin)['runtimes'] if x['platform']=='iOS' and x.get('isAvailable',True)]; r.sort(key=lambda x:x['version'], reverse=True); print(r[0]['identifier'])")
echo "▶ iOS runtime: $RUNTIME"

# Devices we want.
declare -a DEVICES=(
  "iPhone-16-Pro-Max|Quill-iPhone-6.9"
  "iPad-Pro-13-inch-M5-12GB|Quill-iPad-13"
)

# Build app for simulator (shared across both devices).
echo "▶ Building app for simulator…"
xcodebuild -project "Puzzle game.xcodeproj" \
  -scheme "Puzzle game" \
  -configuration Debug \
  -sdk iphonesimulator \
  -destination "generic/platform=iOS Simulator" \
  -derivedDataPath "$PROJECT_ROOT/build/dd-sim" \
  build > /dev/null

APP_PATH=$(find "$PROJECT_ROOT/build/dd-sim/Build/Products/Debug-iphonesimulator" -maxdepth 2 -name "Puzzle game.app" | head -1)
if [ -z "$APP_PATH" ]; then
  echo "✗ App not found after build"
  exit 1
fi
echo "▶ App: $APP_PATH"

for pair in "${DEVICES[@]}"; do
  DEV_TYPE="${pair%%|*}"
  DEV_NAME="${pair##*|}"
  DEV_TYPE_ID="com.apple.CoreSimulator.SimDeviceType.$DEV_TYPE"

  echo ""
  echo "═══ $DEV_NAME ═══"

  # Create or reuse a dedicated simulator.
  UDID=$(xcrun simctl list devices --json \
    | python3 -c "import json,sys; d=json.load(sys.stdin)['devices']; [print(x['udid']) for r in d.values() for x in r if x.get('name')=='$DEV_NAME' and x.get('isAvailable',True)]" \
    | head -1)

  if [ -z "$UDID" ]; then
    echo "▶ Creating simulator '$DEV_NAME'…"
    UDID=$(xcrun simctl create "$DEV_NAME" "$DEV_TYPE_ID" "$RUNTIME")
  fi
  echo "▶ UDID: $UDID"

  # Boot it (idempotent).
  xcrun simctl boot "$UDID" 2>/dev/null || true
  xcrun simctl bootstatus "$UDID" -b > /dev/null

  # Install fresh.
  xcrun simctl uninstall "$UDID" "$BUNDLE_ID" 2>/dev/null || true
  xcrun simctl install "$UDID" "$APP_PATH"

  DEV_OUT="$OUT_DIR/$DEV_NAME"
  mkdir -p "$DEV_OUT"

  for state in home game paywall; do
    echo "▶ Capturing $state…"
    xcrun simctl terminate "$UDID" "$BUNDLE_ID" 2>/dev/null || true
    xcrun simctl launch "$UDID" "$BUNDLE_ID" -SkipOnboarding -DemoState "$state" > /dev/null
    # Give SwiftUI a moment to settle (paywall sheet has an animation).
    sleep 2.5
    xcrun simctl io "$UDID" screenshot "$DEV_OUT/$state.png"
  done

  # Also capture the first onboarding page.
  echo "▶ Capturing onboarding…"
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" 2>/dev/null || true
  # Reset onboarding flag so it shows
  xcrun simctl spawn "$UDID" defaults delete "$BUNDLE_ID" quill.onboarding.completed.v1 2>/dev/null || true
  xcrun simctl launch "$UDID" "$BUNDLE_ID" > /dev/null
  sleep 2.0
  xcrun simctl io "$UDID" screenshot "$DEV_OUT/onboarding.png"

  xcrun simctl shutdown "$UDID" 2>/dev/null || true
done

echo ""
echo "✓ Done. Screenshots in: $OUT_DIR"
find "$OUT_DIR" -name "*.png" -exec ls -lh {} \;
