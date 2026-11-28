import SwiftUI

struct PremiumBanner: View {
    var body: some View {
        HStack(spacing: 16.scaled) {
            Image("ic_crown")
                .resizable()
                .scaledToFit()
                .frame(width: 52.scaled, height: 40.scaled)
            VStack(alignment: .leading, spacing: 4.scaled) {
                Text("remove_ads".localized)
                    .font(AppFont.urbanist(.semiBold, 18))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                Text("enjoy_premium_features".localized)
                    .font(AppFont.urbanist(.medium, 10))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .layoutPriority(1)
            Spacer(minLength: 4.scaled)
            Text("upgrade_now".localized)
                .font(AppFont.urbanist(.semiBold, 11))
                .foregroundColor(AppColors.upgradeText)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .padding(.horizontal, 6.scaled)
                .frame(width: 101.scaled, height: 30.scaled)
                .background(Image("ic_upgrade_bg").resizable())
        }
        .padding(.leading, 16.scaled)
        .padding(.trailing, 16.scaled)
        .frame(height: 82.scaled)
        .background(Image("ic_banner").resizable())
        .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
        .accessibilityIdentifier("settings.premium")
    }
}
