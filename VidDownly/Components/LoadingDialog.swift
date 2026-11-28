import SwiftUI

struct LoadingDialog: View {
    let title: String

    var body: some View {
        ZStack {
            Color.black.opacity(0.77)
                .ignoresSafeArea()
            VStack(spacing: 16.scaled) {
                ZStack {
                    Circle()
                        .stroke(AppColors.textPrimary, lineWidth: 1.5.scaled)
                        .frame(width: 62.scaled, height: 62.scaled)
                    Image(systemName: "play")
                        .font(.system(size: 22.scaled, weight: .regular))
                        .foregroundColor(AppColors.textPrimary)
                        .offset(x: 2.scaled)
                }
                Text(title)
                    .font(AppFont.outfit(.regular, 16))
                    .foregroundColor(AppColors.textPrimary)
            }
            .frame(width: 203.scaled, height: 151.scaled)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 12.scaled, style: .continuous))
            .accessibilityElement(children: .combine)
            .accessibilityIdentifier("loadingDialog")
        }
        .transition(.opacity)
    }
}
