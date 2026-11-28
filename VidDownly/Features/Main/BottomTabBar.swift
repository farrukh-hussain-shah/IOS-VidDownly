import SwiftUI

enum MainTab: CaseIterable {
    case home
    case progress
    case player

    var titleKey: String {
        switch self {
        case .home: return "home"
        case .progress: return "in_progress"
        case .player: return "video_player"
        }
    }

    var icon: String {
        switch self {
        case .home: return "ic_home"
        case .progress: return "ic_prog"
        case .player: return "ic_player"
        }
    }
}

struct BottomTabBar: View {
    @Binding var selection: MainTab

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(AppColors.tabBorder)
                .frame(height: 1)
            HStack(spacing: 0) {
                ForEach(MainTab.allCases, id: \.self) { tab in
                    item(tab)
                }
            }
            .padding(.horizontal, 12.scaled)
            .padding(.top, 13.scaled)
            Spacer(minLength: 0)
        }
        .frame(height: 56.scaled)
        .background(Color.white)
    }

    private func item(_ tab: MainTab) -> some View {
        let isSelected = selection == tab
        let color = isSelected ? AppColors.primary : AppColors.textSecondary
        return Button {
            selection = tab
        } label: {
            VStack(spacing: 6.scaled) {
                Image(tab.icon)
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: 18.scaled, height: 18.scaled)
                Text(tab.titleKey.localized)
                    .font(AppFont.urbanist(.regular, 10))
                    .lineLimit(1)
            }
            .foregroundColor(color)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("tab.\(tab.titleKey)")
    }
}
