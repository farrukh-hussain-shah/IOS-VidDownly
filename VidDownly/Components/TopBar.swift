import SwiftUI

struct TopBar: View {
    let title: String
    let onBack: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 20.scaled) {
                BackButton(action: onBack)
                Text(title)
                    .font(AppFont.urbanist(.medium, 16))
                    .foregroundColor(AppColors.textPrimary)
                Spacer(minLength: 0)
            }
            .padding(.leading, 20.scaled)
            .frame(height: 37.scaled)
            DividerLine()
                .padding(.top, 4.scaled)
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
