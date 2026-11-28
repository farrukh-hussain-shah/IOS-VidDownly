import SwiftUI

struct HomeView: View {
    @State private var isOverlayActive = AppPrefs.isOverlayActive
    @State private var scrollWebsitesToEnd = false
    @State private var isHowToPresented = false

    var body: some View {
        VStack(spacing: 0) {
            header
            DividerLine()
                .padding(.top, 4.scaled)
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    pasteLinkSection
                    exploreHeader
                    WebsiteGrid(websites: Website.all, scrollToEnd: $scrollWebsitesToEnd)
                        .padding(.top, 10.scaled)
                    overlayCard
                        .padding(.top, 18.5.scaled)
                    howToDownloadCard
                        .padding(.top, 13.scaled)
                }
                .padding(.bottom, 24.scaled)
            }
        }
        .overlay(alignment: .bottom) { bottomOverlay }
        .onChange(of: isOverlayActive) { AppPrefs.isOverlayActive = $0 }
        .sheet(isPresented: $isHowToPresented) { HowToDownloadSheet() }
    }

    private var header: some View {
        HStack(spacing: 0) {
            Text("Vid Downly")
                .font(AppFont.urbanist(.bold, 20))
                .foregroundColor(AppColors.textPrimary)
            Spacer(minLength: 0)
            GIFImage(name: "ic_premium_gif")
                .frame(width: 30.scaled, height: 30.scaled)
            TabCountBadge(count: 1)
                .padding(.leading, 19.scaled)
            NavigationLink(value: MainDestination.settings) {
                Image("ic_setting")
                    .resizable()
                    .frame(width: 19.scaled, height: 20.scaled)
                    .contentShape(Rectangle().inset(by: -10))
            }
            .buttonStyle(.plain)
            .padding(.leading, 20.scaled)
            .accessibilityIdentifier("home.settings")
        }
        .frame(height: 37.scaled)
        .padding(.leading, 16.scaled)
        .padding(.trailing, 19.scaled)
    }

    private var pasteLinkSection: some View {
        VStack(alignment: .leading, spacing: 11.scaled) {
            Text("paste_link_to_download".localized)
                .font(AppFont.urbanist(.semiBold, 12))
                .foregroundColor(AppColors.textPrimary)
            HStack(spacing: 12.scaled) {
                Image("ic_link")
                    .resizable()
                    .frame(width: 16.scaled, height: 16.scaled)
                Text("search_or_type_url".localized)
                    .font(AppFont.urbanist(.medium, 12))
                    .foregroundColor(AppColors.textSecondary)
                Spacer(minLength: 0)
                Image("ic_enter")
                    .resizable()
                    .frame(width: 38.scaled, height: 38.scaled)
            }
            .padding(.leading, 16.scaled)
            .padding(.trailing, 4.scaled)
            .frame(height: 46.scaled)
            .overlay(
                RoundedRectangle(cornerRadius: 10.scaled, style: .continuous)
                    .stroke(AppColors.primaryStroke, lineWidth: 1)
            )
        }
        .padding(.horizontal, 16.scaled)
        .padding(.top, 13.scaled)
    }

    private var exploreHeader: some View {
        HStack {
            Text("explore_websites".localized)
                .font(AppFont.urbanist(.semiBold, 12))
                .foregroundColor(AppColors.textPrimary)
            Spacer()
            Button {
                scrollWebsitesToEnd = true
            } label: {
                Image("ic_arow")
                    .resizable()
                    .frame(width: 16.scaled, height: 16.scaled)
                    .contentShape(Rectangle().inset(by: -8))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("home.exploreArrow")
        }
        .padding(.horizontal, 16.scaled)
        .padding(.top, 15.scaled)
    }

    private var overlayCard: some View {
        HStack(spacing: 11.scaled) {
            Image("ic_down")
                .resizable()
                .frame(width: 32.scaled, height: 32.scaled)
            VStack(alignment: .leading, spacing: 6.scaled) {
                Text("downloads_videos_without_open_app".localized)
                    .font(AppFont.urbanist(.semiBold, 12))
                    .foregroundColor(AppColors.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.65)
                Text("fast_background_downloading".localized)
                    .font(AppFont.urbanist(.medium, 10))
                    .foregroundColor(AppColors.textSecondary)
            }
            Spacer(minLength: 8.scaled)
            AppToggle(isOn: $isOverlayActive)
                .accessibilityIdentifier("home.overlayToggle")
        }
        .padding(.leading, 16.scaled)
        .padding(.trailing, 17.scaled)
        .frame(height: 60.scaled)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 10.scaled, style: .continuous))
        .padding(.horizontal, 16.scaled)
    }

    private var howToDownloadCard: some View {
        Button {
            isHowToPresented = true
        } label: {
            howToDownloadLabel
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("home.howTo")
    }

    private var howToDownloadLabel: some View {
        HStack(spacing: 10.scaled) {
            Image("ic_question")
                .resizable()
                .frame(width: 24.scaled, height: 24.scaled)
            Text("how_to_download_video".localized)
                .font(AppFont.urbanist(.semiBold, 12))
                .foregroundColor(AppColors.textPrimary)
            Spacer(minLength: 0)
            Image("ic_arrow")
                .resizable()
                .frame(width: 20.scaled, height: 20.scaled)
        }
        .padding(.leading, 16.scaled)
        .padding(.trailing, 16.scaled)
        .frame(height: 40.scaled)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 10.scaled, style: .continuous))
        .contentShape(Rectangle())
        .padding(.horizontal, 16.scaled)
    }

    @ViewBuilder
    private var bottomOverlay: some View {
        if isOverlayActive {
            HStack {
                Spacer()
                FloatingDownloadButton()
            }
            .padding(.trailing, 16.scaled)
            .padding(.bottom, 138.scaled)
        }
    }
}

private struct TabCountBadge: View {
    let count: Int

    var body: some View {
        Text("\(count)")
            .font(AppFont.urbanist(.semiBold, 12))
            .foregroundColor(AppColors.textPrimary)
            .frame(width: 21.scaled, height: 21.scaled)
            .overlay(
                RoundedRectangle(cornerRadius: 5.scaled, style: .continuous)
                    .stroke(AppColors.textPrimary, lineWidth: 1)
            )
    }
}

private struct FloatingDownloadButton: View {
    var body: some View {
        Circle()
            .fill(AppColors.floatingButton)
            .frame(width: 60.scaled, height: 60.scaled)
            .overlay(
                Image(systemName: "arrow.down.to.line")
                    .font(.system(size: 24.scaled, weight: .bold))
                    .foregroundColor(AppColors.primary)
            )
            .accessibilityElement()
            .accessibilityIdentifier("home.floatingDownload")
    }
}
