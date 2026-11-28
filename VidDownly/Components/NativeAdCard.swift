import SwiftUI

struct NativeAdCard: View {
    var title = "Easypaisa-Mobile Load"
    var subtitle = "A warm welcome to our new customers"
    var actionOpacity: Double = 1

    var body: some View {
        VStack(spacing: 13.scaled) {
            HStack(spacing: 15.scaled) {
                AdLogo()
                VStack(alignment: .leading, spacing: 5.scaled) {
                    HStack(spacing: 6.scaled) {
                        Text(title)
                            .font(AppFont.outfit(.regular, 16))
                            .foregroundColor(AppColors.textPrimary)
                            .lineLimit(1)
                        Text("AD")
                            .font(AppFont.outfit(.medium, 8))
                            .foregroundColor(.white)
                            .padding(.horizontal, 4.scaled)
                            .frame(height: 13.scaled)
                            .background(AppColors.adBadge)
                            .clipShape(RoundedRectangle(cornerRadius: 3.scaled))
                    }
                    Text(subtitle)
                        .font(AppFont.outfit(.regular, 12))
                        .foregroundColor(AppColors.textSecondary)
                        .lineLimit(1)
                }
                Spacer(minLength: 0)
            }
            Text("Install")
                .font(AppFont.outfit(.regular, 16))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 50.scaled)
                .background(AppColors.primary.opacity(actionOpacity))
                .clipShape(RoundedRectangle(cornerRadius: 18.scaled, style: .continuous))
        }
        .padding(12.scaled)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 14.scaled, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14.scaled, style: .continuous)
                .stroke(AppColors.primaryStroke, lineWidth: 1)
        )
    }
}

private struct AdLogo: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 9.scaled, style: .continuous)
            .fill(Color.black)
            .frame(width: 41.scaled, height: 41.scaled)
            .overlay(
                Circle()
                    .stroke(AppColors.primary, lineWidth: 4.scaled)
                    .frame(width: 18.scaled, height: 18.scaled)
            )
    }
}
