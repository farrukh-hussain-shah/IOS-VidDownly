import Foundation

struct OnboardingPage: Identifiable {
    let id: Int
    let image: String
    let titleKey: String
    let descriptionKey: String

    static let all: [OnboardingPage] = [
        OnboardingPage(id: 0, image: "ic_onboarding1", titleKey: "onboarding_title_1", descriptionKey: "onboarding_description_1"),
        OnboardingPage(id: 1, image: "ic_onboarding2", titleKey: "onboarding_title_2", descriptionKey: "onboarding_description_2"),
        OnboardingPage(id: 2, image: "ic_onboarding3", titleKey: "onboarding_title_3", descriptionKey: "onboarding_description_3")
    ]
}
