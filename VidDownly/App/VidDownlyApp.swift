import SwiftUI

@main
struct VidDownlyApp: App {
    @StateObject private var router = AppRouter()
    @ObservedObject private var localization = LocalizationManager.shared

    init() {
        LaunchOptions.apply()
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                RootView()
                    .id(localization.language)
                    .transition(.opacity)
            }
            .environmentObject(router)
            .environmentObject(localization)
            .environment(\.locale, localization.locale)
            .environment(\.layoutDirection, .leftToRight)
            .preferredColorScheme(.light)
        }
    }
}
