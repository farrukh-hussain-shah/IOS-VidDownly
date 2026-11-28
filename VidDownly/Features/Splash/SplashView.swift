import SwiftUI

struct SplashView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var isLoaded = false

    var body: some View {
        ZStack {
            Image("ic_splash_bg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                brand
                Spacer()
                bottomArea
            }
        }
        .accessibilityIdentifier("screen.splash")
    }

    private var brand: some View {
        VStack(spacing: 0) {
            Image("ic_app_icon")
                .resizable()
                .frame(width: 116.scaled, height: 116.scaled)
            Image("ic_stories_hub")
                .resizable()
                .scaledToFit()
                .frame(width: 160.scaled)
                .padding(.top, 18.scaled)
            Text("fast_flexible_powerful_video_downloads".localized)
                .font(AppFont.urbanist(.regular, 14))
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, 8.scaled)
                .padding(.horizontal, 24.scaled)
        }
        .padding(.bottom, 50.scaled)
    }

    private var bottomArea: some View {
        VStack(spacing: 10.scaled) {
            ZStack {
                if isLoaded {
                    PrimaryButton(title: "let_s_start".localized) {
                        router.finishSplash()
                    }
                    .accessibilityIdentifier("splash.getStarted")
                    .transition(.opacity)
                } else {
                    GIFImage(name: "ic_progress", loops: false) {
                        withAnimation { isLoaded = true }
                    }
                    .frame(height: 70.scaled)
                }
            }
            .frame(height: 70.scaled)
            .padding(.horizontal, 16.scaled)

            Text("this_action_may_contain_ad".localized)
                .font(AppFont.urbanist(.regular, 11))
                .foregroundColor(AppColors.textBody)
                .padding(.bottom, 8.scaled)
        }
    }
}
