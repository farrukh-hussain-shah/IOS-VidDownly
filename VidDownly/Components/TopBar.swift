import SwiftUI

struct TopBar: View {
    let title: String
    var trailingIcon: String?
    var showsDivider = true
    let onBack: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 20.scaled) {
                BackButton(action: onBack)
                Text(title)
                    .font(AppFont.urbanist(.medium, 16))
                    .foregroundColor(AppColors.textPrimary)
                    .lineLimit(1)
                Spacer(minLength: 0)
                if let trailingIcon {
                    Image(trailingIcon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24.scaled, height: 24.scaled)
                        .clipShape(RoundedRectangle(cornerRadius: 6.scaled, style: .continuous))
                }
            }
            .padding(.leading, 20.scaled)
            .padding(.trailing, 16.scaled)
            .frame(height: 37.scaled)
            if showsDivider {
                DividerLine()
                    .padding(.top, 4.scaled)
            }
        }
    }
}

struct BackButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image("ic_arrow_back")
                .resizable()
                .frame(width: 16.scaled, height: 16.scaled)
                .contentShape(Rectangle().inset(by: -10))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("back")
    }
}

struct DividerLine: View {
    var body: some View {
        Rectangle()
            .fill(AppColors.primaryLight)
            .frame(height: 1.5.scaled)
    }
}
