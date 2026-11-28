import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var index = 0

    private let pages = OnboardingPage.all

    var body: some View {
        TabView(selection: $index) {
            ForEach(pages) { page in
                OnboardingPageView(
                    page: page,
                    pageCount: pages.count,
                    isLast: page.id == pages.count - 1,
                    onNext: next,
                    onSkip: router.finishOnboarding
                )
                .tag(page.id)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .ignoresSafeArea(edges: .bottom)
        .screen()
        .accessibilityIdentifier("screen.onboarding")
    }

    private func next() {
        if index < pages.count - 1 {
            withAnimation { index += 1 }
        } else {
            router.finishOnboarding()
        }
    }
}

private struct OnboardingPageView: View {
    let page: OnboardingPage
    let pageCount: Int
    let isLast: Bool
    let onNext: () -> Void
    let onSkip: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                Button(action: onSkip) {
                    Text("skip".localized)
                        .font(AppFont.urbanist(.medium, 14))
                        .foregroundColor(AppColors.textSecondary)
                }
                .buttonStyle(.plain)
                .opacity(isLast ? 0 : 1)
                .disabled(isLast)
                .accessibilityIdentifier("onboarding.skip.\(page.id)")
            }
            .frame(height: 21.scaled)
            .padding(.horizontal, 16.scaled)
            .padding(.top, 15.scaled)

            Image(page.image)
                .resizable()
                .scaledToFit()
                .frame(width: 375.scaled, height: 470.scaled)
                .padding(.top, -6.scaled)

            Spacer(minLength: 0)

            Text(page.titleKey.localized)
                .font(AppFont.urbanist(.semiBold, 22))
                .foregroundColor(AppColors.textPrimary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 16.scaled)

            Text(page.descriptionKey.localized)
                .font(AppFont.urbanist(.regular, 14))
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .padding(.horizontal, 30.scaled)
                .padding(.top, 13.scaled)

            PageIndicator(count: pageCount, index: page.id)
                .padding(.top, 38.scaled)

            PrimaryButton(title: (isLast ? "continuee" : "next").localized, action: onNext)
                .padding(.horizontal, 16.scaled)
                .padding(.top, 20.scaled)
                .padding(.bottom, 31.scaled)
                .accessibilityIdentifier("onboarding.next.\(page.id)")
        }
        .ignoresSafeArea(edges: .bottom)
    }
}
