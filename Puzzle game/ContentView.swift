import SwiftUI

struct ContentView: View {
    @State private var showOnboarding: Bool = {
        if DemoMode.skipOnboarding { return false }
        return OnboardingView.shouldShow
    }()

    var body: some View {
        HomeView(demoState: DemoMode.desiredState)
            .fullScreenCover(isPresented: $showOnboarding) {
                OnboardingView(isPresented: $showOnboarding)
            }
    }
}

#Preview {
    ContentView()
}
