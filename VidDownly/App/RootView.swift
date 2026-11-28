import SwiftUI

struct RootView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        ZStack {
            switch router.route {
            case .splash:
                SplashView()
            case .language:
                LanguageView(mode: .firstLaunch)
            case .onboarding:
                OnboardingView()
            case .main:
                MainView()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: router.route)
        .toastHost()
    }
}
