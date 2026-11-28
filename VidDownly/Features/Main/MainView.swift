import SwiftUI

enum MainDestination: Hashable {
    case settings
    case language
    case platform(Platform)
    case browser(Platform)
    case generate(GenerateKind, Platform)
}

struct MainView: View {
    @State private var tab: MainTab = .home

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ZStack {
                    switch tab {
                    case .home:
                        HomeView()
                    case .progress:
                        InProgressView()
                    case .player:
                        PlayerView()
                    }
                }
                .frame(maxHeight: .infinity)
                BottomTabBar(selection: $tab)
            }
            .ignoresSafeArea(.container, edges: .bottom)
            .screen()
            .navigationDestination(for: MainDestination.self) { destination in
                switch destination {
                case .settings:
                    SettingsView()
                case .language:
                    LanguageView(mode: .settings)
                case .platform(let platform):
                    PlatformView(platform: platform)
                case .browser(let platform):
                    BrowserView(platform: platform)
                case .generate(let kind, let platform):
                    GenerateView(kind: kind, platform: platform)
                }
            }
        }
    }
}
