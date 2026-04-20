import SwiftUI
import SwiftData

@main
struct Puzzle_gameApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(Brand.accent)
        }
        .modelContainer(for: PlayerStats.self)
    }
}
