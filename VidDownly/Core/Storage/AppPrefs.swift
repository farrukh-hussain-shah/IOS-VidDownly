import Foundation

enum AppPrefs {
    @Pref("languageCode", default: "")
    static var languageCode: String

    @Pref("isLanguageSelected", default: false)
    static var isLanguageSelected: Bool

    @Pref("isOnboardingCompleted", default: false)
    static var isOnboardingCompleted: Bool

    @Pref("isOverlayActive", default: false)
    static var isOverlayActive: Bool

    @Pref("isIncognitoEnabled", default: false)
    static var isIncognitoEnabled: Bool

    @Pref("isDownloadOnlyThroughWifi", default: false)
    static var isDownloadOnlyThroughWifi: Bool

    @Pref("isWebsitesEnabled", default: true)
    static var isWebsitesEnabled: Bool

    @Pref("isPrivateStorage", default: false)
    static var isPrivateStorage: Bool

    @Pref("searchEngine", default: "Google")
    static var searchEngine: String

    static func reset() {
        guard let domain = Bundle.main.bundleIdentifier else { return }
        UserDefaults.standard.removePersistentDomain(forName: domain)
    }
}
