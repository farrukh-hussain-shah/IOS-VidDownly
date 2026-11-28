import SwiftUI

struct PrimaryButton: View {
    let title: String
    var height: CGFloat = Dimens.buttonHeight
    var cornerRadius: CGFloat = 16
    var font: Font = AppFont.urbanist(.semiBold, 16)
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(font)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: height.scaled)
                .background(AppColors.primary)
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius.scaled, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
