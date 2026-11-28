import SwiftUI

struct InProgressView: View {
    @State private var isHowToPresented = false

    var body: some View {
        VStack(spacing: 0) {
            TabHeader(titleKey: "in_progress")
            EmptyDownloadsView { isHowToPresented = true }
                .padding(.top, 205.scaled)
            Spacer(minLength: 0)
        }
        .sheet(isPresented: $isHowToPresented) { HowToDownloadSheet() }
    }
}

struct PlayerView: View {
    @State private var filter = "All"
    @State private var isHowToPresented = false

    private let filters = ["All", "Facebook", "Instagram", "Tiktok", "Twitter", "LinkedIn", "Pinterest"]

    var body: some View {
        VStack(spacing: 0) {
            TabHeader(titleKey: "player")
            HStack(spacing: 16.scaled) {
                MediaSourceCard(icon: "ic_device", titleKey: "device_videos", tint: AppColors.primary)
                MediaSourceCard(icon: "ic_audioo", titleKey: "device_audios", tint: AppColors.audioTint)
            }
            .padding(.horizontal, 16.scaled)
            .padding(.top, 16.scaled)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 9.scaled) {
                    ForEach(filters, id: \.self) { item in
                        FilterChip(title: item, isSelected: filter == item) { filter = item }
                    }
                }
                .padding(.horizontal, 16.scaled)
            }
            .padding(.top, 17.scaled)

            EmptyDownloadsView { isHowToPresented = true }
                .padding(.top, 83.scaled)
            Spacer(minLength: 0)
        }
        .sheet(isPresented: $isHowToPresented) { HowToDownloadSheet() }
    }
}

private struct TabHeader: View {
    let titleKey: String

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(titleKey.localized)
                    .font(AppFont.urbanist(.bold, 20))
                    .foregroundColor(AppColors.textPrimary)
                Spacer()
                Button {
                    ToastCenter.shared.show("coming_soon".localized)
                } label: {
                    HStack(spacing: 6.scaled) {
                        Image("ic_lock")
                            .resizable()
                            .frame(width: 11.scaled, height: 11.scaled)
                        Text("private_folder".localized)
                            .font(AppFont.outfit(.regular, 10))
                            .foregroundColor(.white)
                    }
                    .frame(width: 98.scaled, height: 24.scaled)
                    .background(AppColors.primary.opacity(0.65))
                    .clipShape(RoundedRectangle(cornerRadius: 6.scaled, style: .continuous))
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("tab.privateFolder")
            }
            .frame(height: 37.scaled)
            .padding(.horizontal, 16.scaled)
            DividerLine()
                .padding(.top, 4.scaled)
        }
    }
}

private struct EmptyDownloadsView: View {
    let onHowTo: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Image("ic_undraw")
                .resizable()
                .scaledToFit()
                .frame(width: 150.scaled, height: 131.scaled)
            Text("nothing_downloaded_yet".localized)
                .font(AppFont.outfit(.medium, 12))
                .foregroundColor(AppColors.textPrimary)
                .padding(.top, 13.scaled)
            Text("paste_or_select_video_link_to_begin_downloading".localized)
                .font(AppFont.outfit(.regular, 10))
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, 8.scaled)
            Button(action: onHowTo) {
                HStack(spacing: 8.scaled) {
                    Image("ic_question")
                        .resizable()
                        .frame(width: 14.scaled, height: 14.scaled)
                    Text("how_to_download_caps".localized)
                        .font(AppFont.outfit(.medium, 10))
                        .foregroundColor(AppColors.primary)
                }
                .padding(.horizontal, 16.scaled)
                .frame(height: 35.scaled)
                .background(AppColors.primaryLight)
                .clipShape(RoundedRectangle(cornerRadius: 8.scaled, style: .continuous))
            }
            .buttonStyle(.plain)
            .padding(.top, 16.scaled)
            .accessibilityIdentifier("empty.howTo")
        }
        .padding(.horizontal, 32.scaled)
    }
}

private struct MediaSourceCard: View {
    let icon: String
    let titleKey: String
    let tint: Color

    var body: some View {
        Button {
            ToastCenter.shared.show("coming_soon".localized)
        } label: {
            VStack(spacing: 8.scaled) {
                Image(icon)
                    .resizable()
                    .frame(width: 24.scaled, height: 24.scaled)
                Text(titleKey.localized)
                    .font(AppFont.outfit(.regular, 12))
                    .foregroundColor(AppColors.textPrimary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 70.scaled)
            .background(tint.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16.scaled, style: .continuous)
                    .stroke(tint.opacity(0.15), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title == "All" ? "filter_all".localized : title)
                .font(AppFont.outfit(.regular, 12))
                .foregroundColor(isSelected ? .white : AppColors.textPrimary)
                .padding(.horizontal, 20.scaled)
                .frame(height: 30.scaled)
                .background(isSelected ? AppColors.primary : AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 8.scaled, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("filter.\(title)")
    }
}
