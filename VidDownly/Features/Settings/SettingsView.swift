import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isIncognitoEnabled = AppPrefs.isIncognitoEnabled
    @State private var isWifiOnly = AppPrefs.isDownloadOnlyThroughWifi
    @State private var isWebsitesEnabled = AppPrefs.isWebsitesEnabled

    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: "settings".localized) { dismiss() }
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    PremiumBanner()
                        .padding(.top, 7.5.scaled)
                    generalSection
                    downloadSection
                    browserSection
                }
                .padding(.horizontal, 16.scaled)
                .padding(.bottom, 40.scaled)
            }
            .accessibilityIdentifier("settings.list")
        }
        .screen()
        .onChange(of: isIncognitoEnabled) { isOn in
            AppPrefs.isIncognitoEnabled = isOn
            ToastCenter.shared.show((isOn ? "incognito_on" : "incognito_off").localized)
        }
        .onChange(of: isWifiOnly) { isOn in
            AppPrefs.isDownloadOnlyThroughWifi = isOn
            ToastCenter.shared.show((isOn ? "wifi_only_on" : "wifi_only_off").localized)
        }
        .onChange(of: isWebsitesEnabled) { isOn in
            AppPrefs.isWebsitesEnabled = isOn
        }
        .accessibilityIdentifier("screen.settings")
    }

    private var generalSection: some View {
        SettingsSection(titleKey: "general") {
            NavigationLink(value: MainDestination.language) {
                SettingsRow(icon: "ic_language", titleKey: "app_language", subtitle: "app_language_subtitle".localized)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("settings.language")

            ShareLink(item: "share_message".localized) {
                SettingsRow(icon: "ic_sharede", titleKey: "share_the_app", subtitle: "share_the_app_subtitle".localized)
            }
            .buttonStyle(.plain)

            SettingsRow(icon: "ic_privacy", titleKey: "privacy_policy", subtitle: "privacy_policy_subtitle".localized)

            SettingsRow(icon: "ic_incognito", titleKey: "incognito_mode", accessory: .toggle($isIncognitoEnabled))

            SettingsRow(icon: "ic_globe", titleKey: "customized_websites")
        }
    }

    private var downloadSection: some View {
        SettingsSection(titleKey: "download") {
            SettingsRow(icon: "ic_wifi", titleKey: "download_wifi_only", accessory: .toggle($isWifiOnly))

            SettingsRow(icon: "ic_storage", titleKey: "storage_location", subtitle: "/storage/emulated/Downloads/video")
        }
    }

    private var browserSection: some View {
        SettingsSection(titleKey: "browser") {
            SettingsRow(icon: "ic_globe", titleKey: "websites", accessory: .toggle($isWebsitesEnabled))

            SettingsRow(icon: "ic_searched", titleKey: "search_engine", subtitle: AppPrefs.searchEngine)
        }
    }
}
