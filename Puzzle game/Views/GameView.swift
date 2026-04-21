import SwiftUI
import SwiftData

struct GameView: View {
    @State private var model: GameViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(QuillStore.self) private var store
    @Query private var stats: [PlayerStats]
    @State private var hasRecordedCompletion = false
    @State private var showPaywall = false

    let isDaily: Bool
    let dailyKey: Int

    init(pack: WordPack, isDaily: Bool = false, dailyKey: Int = 0) {
        // Seed the daily puzzle from the date so everyone sees the same one.
        let seed: UInt64? = isDaily && dailyKey != 0 ? UInt64(dailyKey) : nil
        _model = State(initialValue: GameViewModel(pack: pack, seed: seed))
        self.isDaily = isDaily
        self.dailyKey = dailyKey
    }

    private var primaryStats: PlayerStats? { stats.first }

    private var hintsRemainingDisplay: String {
        if store.plusIsActive { return "∞" }
        return "\(primaryStats?.hintsRemainingToday ?? PlayerStats.freeHintsPerDay)"
    }

    private var hintsAvailable: Bool {
        if store.plusIsActive { return !model.isComplete }
        return (primaryStats?.hintsRemainingToday ?? 0) > 0 && !model.isComplete
    }

    var body: some View {
        ZStack {
            Brand.pageBackground.ignoresSafeArea()
            VStack(spacing: 16) {
                header
                GridView(model: model)
                    .padding(.horizontal)
                progressBar
                ScrollView {
                    WordListView(placed: model.puzzle.placedWords, foundIDs: model.foundWordIDs)
                        .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .navigationTitle(model.pack.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    model.restart()
                    hasRecordedCompletion = false
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
            }
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    useHint()
                } label: {
                    Label(hintsRemainingDisplay, systemImage: "lightbulb.fill")
                        .labelStyle(.titleAndIcon)
                }
                .disabled(!hintsAvailable)
            }
        }
        .onChange(of: model.isComplete) { _, complete in
            guard complete, !hasRecordedCompletion else { return }
            hasRecordedCompletion = true
            let target = primaryStats ?? {
                let new = PlayerStats()
                modelContext.insert(new)
                return new
            }()
            target.recordCompletion(isDaily: isDaily, dailyKey: dailyKey)
            try? modelContext.save()
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView().environment(store)
        }
        .overlay {
            if model.isComplete {
                WinOverlay(
                    theme: model.pack.name,
                    streak: primaryStats?.currentStreak ?? 0,
                    totalCompleted: primaryStats?.totalPuzzlesCompleted ?? 0
                ) {
                    model.restart()
                    hasRecordedCompletion = false
                } onExit: {
                    dismiss()
                }
            }
        }
        .animation(.snappy, value: model.isComplete)
    }

    private func useHint() {
        if store.plusIsActive {
            model.revealHint()
            return
        }
        guard let target = primaryStats else { return }
        if target.hintsRemainingToday == 0 {
            showPaywall = true
            return
        }
        guard target.consumeHint() else { return }
        model.revealHint()
        try? modelContext.save()
    }

    private var header: some View {
        HStack {
            Label("\(model.foundWordIDs.count) / \(model.puzzle.placedWords.count)", systemImage: "checkmark.seal.fill")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Brand.muted)
            Spacer()
            if let word = model.lastAcceptedWord {
                Text("Found: \(word)")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Brand.accent)
                    .transition(.opacity)
                    .id(word)
            }
        }
        .padding(.horizontal)
        .animation(.snappy, value: model.lastAcceptedWord)
    }

    private var progressBar: some View {
        let total = max(1, model.puzzle.placedWords.count)
        let progress = Double(model.foundWordIDs.count) / Double(total)
        return ProgressView(value: progress)
            .tint(Brand.accent)
            .padding(.horizontal)
    }
}

private struct WinOverlay: View {
    let theme: String
    let streak: Int
    let totalCompleted: Int
    let onPlayAgain: () -> Void
    let onExit: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.35).ignoresSafeArea()
            VStack(spacing: 16) {
                Image(systemName: "rosette")
                    .font(.system(size: 56))
                    .foregroundStyle(Brand.accent)
                Text("Puzzle complete!")
                    .font(.title2.bold())
                    .foregroundStyle(Brand.ink)
                Text(theme)
                    .foregroundStyle(Brand.muted)
                HStack(spacing: 24) {
                    stat(value: "\(streak)", label: "Streak", symbol: "flame.fill", tint: Brand.streakFlame)
                    stat(value: "\(totalCompleted)", label: "Solved", symbol: "checkmark.seal.fill", tint: Brand.accent)
                }
                .padding(.vertical, 8)
                HStack {
                    Button("Home", action: onExit)
                        .buttonStyle(.bordered)
                    Button("New puzzle", action: onPlayAgain)
                        .buttonStyle(.borderedProminent)
                }
                .padding(.top, 4)
            }
            .padding(28)
            .background(Brand.elevatedSurface, in: RoundedRectangle(cornerRadius: 24))
            .shadow(radius: 20, y: 10)
            .padding(.horizontal, 40)
        }
    }

    private func stat(value: String, label: String, symbol: String, tint: Color) -> some View {
        VStack(spacing: 4) {
            Label(value, systemImage: symbol)
                .font(.title3.bold())
                .foregroundStyle(tint)
            Text(label)
                .font(.caption)
                .foregroundStyle(Brand.muted)
        }
    }
}
