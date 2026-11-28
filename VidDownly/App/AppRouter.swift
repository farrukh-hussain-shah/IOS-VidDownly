import SwiftUI

enum AppRoute {
    case splash
    case language
    case onboarding
    case main
}

final class AppRouter: ObservableObject {
    @Published var route: AppRoute = .splash

    func finishSplash() {
        if !AppPrefs.isLanguageSelected {
            route = .language
        } else if !AppPrefs.isOnboardingCompleted {
            route = .onboarding
        } else {
            route = .main
        }
    }

    func finishLanguage() {
        AppPrefs.isLanguageSelected = true
        route = .onboarding
    }

    func finishOnboarding() {
        AppPrefs.isOnboardingCompleted = true
        route = .main
    }
}
