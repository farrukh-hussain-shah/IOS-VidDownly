import SwiftUI

struct InProgressView: View {
    var body: some View {
        EmptyTabView(titleKey: "in_progress", icon: "ic_prog")
            .accessibilityIdentifier("screen.progress")
    }
}

struct PlayerView: View {
    var body: some View {
        EmptyTabView(titleKey: "video_player", icon: "ic_player")
            .accessibilityIdentifier("screen.player")
    }
}

private struct EmptyTabView: View {
    let titleKey: String
    let icon: String

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(titleKey.localized)
                    .font(AppFont.urbanist(.bold, 20))
                    .foregroundColor(AppColors.textPrimary)
                Spacer()
            }
            .frame(height: 37.scaled)
            .padding(.horizontal, 16.scaled)
            DividerLine()
                .padding(.top, 4.scaled)
            Spacer()
            VStack(spacing: 10.scaled) {
                Image(icon)
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: 40.scaled, height: 40.scaled)
                    .foregroundColor(AppColors.primary)
                Text("nothing_downloaded_yet".localized)
                    .font(AppFont.urbanist(.semiBold, 16))
                    .foregroundColor(AppColors.textPrimary)
                Text("paste_or_select_video_link_to_begin_downloading".localized)
                    .font(AppFont.urbanist(.medium, 12))
                    .foregroundColor(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 32.scaled)
            Spacer()
        }
    }
}
