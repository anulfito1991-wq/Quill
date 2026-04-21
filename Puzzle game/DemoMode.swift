import Foundation

/// Launch-argument controls for App Store screenshot generation and demos.
/// Pass via `xcrun simctl launch … --args -SkipOnboarding -DemoState home`
enum DemoMode {
    static let skipOnboardingArg = "-SkipOnboarding"
    static let demoStateArg = "-DemoState"

    static var skipOnboarding: Bool {
        CommandLine.arguments.contains(skipOnboardingArg)
    }

    enum State: String {
        case home, game, paywall
    }

    static var desiredState: State? {
        guard let i = CommandLine.arguments.firstIndex(of: demoStateArg),
              i + 1 < CommandLine.arguments.count else { return nil }
        return State(rawValue: CommandLine.arguments[i + 1])
    }
}
