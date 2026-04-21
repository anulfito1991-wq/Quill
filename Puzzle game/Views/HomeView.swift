import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(QuillStore.self) private var store
    @Query private var stats: [PlayerStats]
    @State private var activePack: WordPack?
    @State private var showPaywall = false
    @State private var isOpeningDaily = false
    @State private var didBootstrap = false

    var demoState: DemoMode.State? = nil

    private var primaryStats: PlayerStats? { stats.first }

    private func applyDemoState() {
        guard let demoState else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
            switch demoState {
            case .home:
                break
            case .game:
                isOpeningDaily = false
                activePack = WordPacks.animals
            case .paywall:
                showPaywall = true
            }
        }
    }

    private var todayDailyKey: Int {
        let c = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        return (c.year ?? 0) * 10000 + (c.month ?? 0) * 100 + (c.day ?? 0)
    }

    private var dailyComplete: Bool {
        primaryStats?.lastDailyCompletedKey == todayDailyKey
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    statsRow
                    heroCard
                    sectionHeader("Packs")
                    packGrid
                }
                .padding()
            }
            .scrollContentBackground(.hidden)
            .background(Brand.pageBackground)
            .navigationTitle("Quill")
            .toolbarColorScheme(nil, for: .navigationBar)
            .navigationDestination(item: $activePack) { pack in
                if isOpeningDaily {
                    GameView(pack: pack, isDaily: true, dailyKey: todayDailyKey)
                } else {
                    GameView(pack: pack)
                }
            }
            .sheet(isPresented: $showPaywall) {
                PaywallView()
                    .environment(store)
            }
            .onAppear {
                guard !didBootstrap else { return }
                didBootstrap = true
                if stats.isEmpty {
                    modelContext.insert(PlayerStats())
                    try? modelContext.save()
                }
                applyDemoState()
            }
        }
    }

    private var statsRow: some View {
        HStack(spacing: 12) {
            statTile(value: "\(primaryStats?.currentStreak ?? 0)",
                     label: "Day streak", symbol: "flame.fill", tint: Brand.streakFlame)
            statTile(value: "\(primaryStats?.totalPuzzlesCompleted ?? 0)",
                     label: "Solved", symbol: "checkmark.seal.fill", tint: Brand.accent)
            statTile(value: "\(primaryStats?.hintsRemainingToday ?? PlayerStats.freeHintsPerDay)",
                     label: "Hints left", symbol: "lightbulb.fill", tint: Brand.hintRing)
        }
    }

    private func statTile(value: String, label: String, symbol: String, tint: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: symbol)
                .foregroundStyle(tint)
                .font(.title3)
            Text(value)
                .font(.title3.bold())
                .foregroundStyle(Brand.ink)
                .contentTransition(.numericText())
            Text(label)
                .font(.caption)
                .foregroundStyle(Brand.muted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Brand.elevatedSurface, in: RoundedRectangle(cornerRadius: 14))
    }

    private var heroCard: some View {
        Button {
            isOpeningDaily = true
            activePack = WordPacks.dailyPack()
        } label: {
            HStack(spacing: 16) {
                Image(systemName: dailyComplete ? "checkmark.circle.fill" : "calendar.badge.clock")
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundStyle(.white)
                VStack(alignment: .leading, spacing: 4) {
                    Text(dailyComplete ? "Daily complete — play again?" : "Today's Puzzle")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text(Date.now.formatted(date: .abbreviated, time: .omitted))
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.white.opacity(0.9))
            }
            .padding(20)
            .background(
                LinearGradient(
                    colors: dailyComplete
                        ? [Color(red: 76/255, green: 112/255, blue: 82/255),
                           Color(red: 58/255, green: 90/255, blue: 66/255)]
                        : [Brand.accent, Brand.accent.opacity(0.75)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                in: RoundedRectangle(cornerRadius: 20)
            )
        }
        .buttonStyle(.plain)
    }

    private func sectionHeader(_ text: String) -> some View {
        HStack {
            Text(text)
                .font(.title3.bold())
                .foregroundStyle(Brand.ink)
            Spacer()
        }
    }

    private var packGrid: some View {
        let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]
        return LazyVGrid(columns: columns, spacing: 12) {
            ForEach(WordPacks.all) { pack in
                Button {
                    if pack.isLocked && !store.plusIsActive {
                        showPaywall = true
                    } else {
                        isOpeningDaily = false
                        activePack = pack
                    }
                } label: {
                    PackCard(pack: pack, effectivelyLocked: pack.isLocked && !store.plusIsActive)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct PackCard: View {
    let pack: WordPack
    let effectivelyLocked: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: pack.symbolName)
                    .font(.title2)
                    .foregroundStyle(Brand.accent)
                Spacer()
                if effectivelyLocked {
                    Image(systemName: "lock.fill")
                        .foregroundStyle(Brand.muted)
                        .font(.footnote)
                }
            }
            Text(pack.name)
                .font(.headline)
                .foregroundStyle(Brand.ink)
            Text("\(pack.words.count) words")
                .font(.caption)
                .foregroundStyle(Brand.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Brand.elevatedSurface, in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            if effectivelyLocked {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.black.opacity(0.04))
            }
        }
    }
}

