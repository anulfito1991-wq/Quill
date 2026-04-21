import SwiftUI
import SwiftData

@main
struct Puzzle_gameApp: App {
    @State private var store = QuillStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(Brand.accent)
                .environment(store)
                .task { await store.bootstrap() }
        }
        .modelContainer(for: PlayerStats.self)
    }
}
