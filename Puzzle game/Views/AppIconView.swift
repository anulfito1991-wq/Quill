import SwiftUI

struct IconPalette: Identifiable {
    let id: String
    let name: String
    let background: [Color]
    let letters: Color
    let lettersDim: Color
    let accent: Color
    let shaft: Color
    let vane: Color
    let vaneShadow: Color

    static let parchmentAndInk = IconPalette(
        id: "parchment-ink",
        name: "Parchment & Ink",
        background: [
            Color(red: 245/255, green: 234/255, blue: 208/255),
            Color(red: 230/255, green: 215/255, blue: 180/255)
        ],
        letters: Color(red: 28/255, green: 38/255, blue: 56/255),
        lettersDim: Color(red: 28/255, green: 38/255, blue: 56/255).opacity(0.28),
        accent: Color(red: 158/255, green: 42/255, blue: 43/255),
        shaft: Color(red: 28/255, green: 38/255, blue: 56/255),
        vane: Color(red: 48/255, green: 62/255, blue: 86/255),
        vaneShadow: Color(red: 20/255, green: 28/255, blue: 42/255)
    )
}

struct AppIconView: View {
    var size: CGFloat = 1024
    var palette: IconPalette = .parchmentAndInk

    private let gridLetters: [[String]] = [
        ["Q", "U", "I", "L", "L"],
        ["R", "W", "O", "R", "D"],
        ["E", "A", "S", "K", "N"],
        ["A", "D", "L", "I", "O"],
        ["D", "T", "S", "E", "T"]
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: palette.background,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Subtle paper texture via overlay noise (cheap: radial gradient)
            RadialGradient(
                colors: [.black.opacity(0.04), .clear],
                center: .bottomTrailing,
                startRadius: size * 0.1,
                endRadius: size * 0.9
            )

            grid

            // Underline/trace beneath QUILL row
            trace

            // Feather in top-right corner as brand mark
            Feather(palette: palette)
                .frame(width: size * 0.42, height: size * 0.42)
                .position(x: size * 0.78, y: size * 0.18)
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.2237, style: .continuous))
    }

    private var grid: some View {
        VStack(spacing: size * 0.018) {
            ForEach(0..<gridLetters.count, id: \.self) { r in
                HStack(spacing: size * 0.018) {
                    ForEach(0..<gridLetters[r].count, id: \.self) { c in
                        let isQuillRow = (r == 0)
                        Text(gridLetters[r][c])
                            .font(.system(size: size * 0.10,
                                          weight: isQuillRow ? .bold : .regular,
                                          design: .serif))
                            .foregroundStyle(isQuillRow ? palette.letters : palette.lettersDim)
                            .frame(width: size * 0.13, height: size * 0.13)
                    }
                }
            }
        }
        .padding(.horizontal, size * 0.12)
        .padding(.top, size * 0.30)
        .padding(.bottom, size * 0.08)
    }

    private var trace: some View {
        Path { p in
            p.move(to: CGPoint(x: size * 0.16, y: size * 0.42))
            p.addLine(to: CGPoint(x: size * 0.78, y: size * 0.42))
        }
        .stroke(
            LinearGradient(
                colors: [palette.accent.opacity(0.95), palette.accent],
                startPoint: .leading, endPoint: .trailing
            ),
            style: StrokeStyle(lineWidth: size * 0.032, lineCap: .round)
        )
        .shadow(color: palette.accent.opacity(0.35), radius: size * 0.015, y: size * 0.004)
    }
}

private struct Feather: View {
    let palette: IconPalette

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                // Vane (feathery part) — asymmetric leaf shape
                VaneShape()
                    .fill(
                        LinearGradient(
                            colors: [palette.vane, palette.vaneShadow],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .black.opacity(0.25), radius: w * 0.02, x: w * 0.01, y: w * 0.015)

                // Barbs (thin diagonal strokes across vane)
                BarbsShape()
                    .stroke(palette.vaneShadow.opacity(0.55), lineWidth: w * 0.006)

                // Shaft (central spine)
                ShaftShape()
                    .stroke(palette.shaft, style: StrokeStyle(lineWidth: w * 0.022, lineCap: .round))

                // Nib (ink tip)
                NibShape()
                    .fill(palette.shaft)
            }
            .frame(width: w, height: h)
            .rotationEffect(.degrees(-12))
        }
    }
}

/// Feather vane — asymmetric teardrop, widest ~40% from nib.
/// Coordinate system: nib at bottom-right (1, 1), tip at top-left (0, 0).
private struct VaneShape: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width, h = rect.height
        let nib = CGPoint(x: w * 0.90, y: h * 0.92)
        let tip = CGPoint(x: w * 0.18, y: h * 0.08)
        // Outer (upper-left) bulge of the vane — the feathery side
        let outerCtl = CGPoint(x: w * 0.05, y: h * 0.55)
        // Inner (lower-right) near-straight edge along the shaft
        let innerCtl = CGPoint(x: w * 0.62, y: h * 0.58)

        var p = Path()
        p.move(to: nib)
        p.addQuadCurve(to: tip, control: outerCtl)
        p.addQuadCurve(to: nib, control: innerCtl)
        p.closeSubpath()
        return p
    }
}

/// Diagonal barb strokes across the vane.
private struct BarbsShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        let count = 9
        for i in 0..<count {
            let t = CGFloat(i) / CGFloat(count - 1)
            // points along the shaft from tip to nib
            let shaftX = w * 0.18 + (w * 0.72) * t
            let shaftY = h * 0.08 + (h * 0.84) * t
            // outer endpoint on the vane (perpendicular-ish, outward)
            let reach = (1 - abs(t - 0.45) * 1.6) * w * 0.35
            let outerX = shaftX - reach * 0.75
            let outerY = shaftY - reach * 0.55
            p.move(to: CGPoint(x: shaftX, y: shaftY))
            p.addLine(to: CGPoint(x: outerX, y: outerY))
        }
        return p
    }
}

private struct ShaftShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        p.move(to: CGPoint(x: w * 0.18, y: h * 0.08))
        p.addQuadCurve(
            to: CGPoint(x: w * 0.90, y: h * 0.92),
            control: CGPoint(x: w * 0.60, y: h * 0.40)
        )
        return p
    }
}

private struct NibShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let w = rect.width, h = rect.height
        let tip = CGPoint(x: w * 0.96, y: h * 0.98)
        let left = CGPoint(x: w * 0.82, y: h * 0.86)
        let right = CGPoint(x: w * 0.92, y: h * 0.80)
        p.move(to: tip)
        p.addLine(to: left)
        p.addQuadCurve(to: right, control: CGPoint(x: w * 0.84, y: h * 0.78))
        p.closeSubpath()
        return p
    }
}

struct IconCompareView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Text("Quill — v2")
                    .font(.headline)
                AppIconView(size: 280)
                    .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
                Text("Home-screen @180")
                AppIconView(size: 180)
                    .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview("Compare") { IconCompareView() }
#Preview("1024 master") { AppIconView(size: 1024).padding() }
