import SwiftUI

struct OnboardingPage: Identifiable {
    let id = UUID()
    let symbol: String
    let title: String
    let body: String
}

private let onboardingPages: [OnboardingPage] = [
    .init(
        symbol: "calendar.badge.clock",
        title: "A puzzle a day.",
        body: "One fresh word search every morning. Same grid for everyone — quiet, dependable, yours to solve on your own time."
    ),
    .init(
        symbol: "square.grid.3x3.fill",
        title: "Themed packs, deep pools.",
        body: "Ten free packs out of the box, plus more in Quill Plus. Each pack holds dozens of words, so every replay is a different set."
    ),
    .init(
        symbol: "flame.fill",
        title: "Your streak lives with you.",
        body: "Complete any puzzle to extend your streak. Everything stays on your device. No accounts, no ads, no data to sign away."
    )
]

struct OnboardingView: View {
    @Binding var isPresented: Bool
    @State private var pageIndex: Int = 0

    var body: some View {
        ZStack {
            Brand.pageBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer(minLength: 24)

                TabView(selection: $pageIndex) {
                    ForEach(Array(onboardingPages.enumerated()), id: \.offset) { idx, page in
                        OnboardingPageView(page: page)
                            .tag(idx)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.snappy, value: pageIndex)

                Spacer(minLength: 12)

                pageDots
                    .padding(.bottom, 24)

                primaryButton
                    .padding(.horizontal, 24)
                    .padding(.bottom, 12)

                skipButton
                    .padding(.bottom, 24)
            }
        }
    }

    private var pageDots: some View {
        HStack(spacing: 8) {
            ForEach(0..<onboardingPages.count, id: \.self) { idx in
                Circle()
                    .fill(idx == pageIndex ? Brand.accent : Brand.muted.opacity(0.4))
                    .frame(width: idx == pageIndex ? 10 : 8,
                           height: idx == pageIndex ? 10 : 8)
                    .animation(.snappy, value: pageIndex)
            }
        }
    }

    private var primaryButton: some View {
        Button {
            if pageIndex < onboardingPages.count - 1 {
                withAnimation(.snappy) { pageIndex += 1 }
            } else {
                finish()
            }
        } label: {
            Text(pageIndex < onboardingPages.count - 1 ? "Continue" : "Start playing")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(Brand.accent, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var skipButton: some View {
        Group {
            if pageIndex < onboardingPages.count - 1 {
                Button("Skip") { finish() }
                    .font(.footnote)
                    .foregroundStyle(Brand.muted)
            } else {
                Color.clear.frame(height: 16)
            }
        }
    }

    private func finish() {
        UserDefaults.standard.set(true, forKey: OnboardingView.completedKey)
        withAnimation(.snappy) { isPresented = false }
    }

    static let completedKey = "quill.onboarding.completed.v1"

    static var shouldShow: Bool {
        !UserDefaults.standard.bool(forKey: completedKey)
    }
}

private struct OnboardingPageView: View {
    let page: OnboardingPage

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            ZStack {
                Circle()
                    .fill(Brand.accent.opacity(0.12))
                    .frame(width: 140, height: 140)
                Image(systemName: page.symbol)
                    .font(.system(size: 60, weight: .semibold))
                    .foregroundStyle(Brand.accent)
            }
            VStack(spacing: 12) {
                Text(page.title)
                    .font(.largeTitle.bold())
                    .foregroundStyle(Brand.ink)
                    .multilineTextAlignment(.center)
                Text(page.body)
                    .font(.body)
                    .foregroundStyle(Brand.muted)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            Spacer()
            Spacer()
        }
        .padding(.horizontal)
    }
}

#Preview("Onboarding") {
    StatefulPreviewWrapper(true) { binding in
        OnboardingView(isPresented: binding)
    }
}

private struct StatefulPreviewWrapper<Value, Content: View>: View {
    @State var value: Value
    let content: (Binding<Value>) -> Content
    init(_ initial: Value, @ViewBuilder content: @escaping (Binding<Value>) -> Content) {
        _value = State(initialValue: initial)
        self.content = content
    }
    var body: some View {
        content($value)
    }
}
