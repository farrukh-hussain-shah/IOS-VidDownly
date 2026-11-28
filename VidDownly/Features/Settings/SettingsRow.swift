import SwiftUI

struct SettingsSection<Content: View>: View {
    let titleKey: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 13.scaled) {
            Text(titleKey.localized)
                .font(AppFont.urbanist(.medium, 16))
                .foregroundColor(AppColors.textPrimary)
                .padding(.bottom, -1.scaled)
            content
        }
        .padding(.top, 19.scaled)
    }
}

struct SettingsRow: View {
    enum Accessory {
        case chevron
        case toggle(Binding<Bool>)
    }

    let icon: String
    let titleKey: String
    var subtitle: String?
    var accessory: Accessory = .chevron

    var body: some View {
        HStack(spacing: 16.scaled) {
            Image(icon)
                .resizable()
                .frame(width: 24.scaled, height: 24.scaled)
            VStack(alignment: .leading, spacing: 5.scaled) {
                Text(titleKey.localized)
                    .font(AppFont.urbanist(.semiBold, 14))
                    .foregroundColor(AppColors.textPrimary)
                if let subtitle {
                    Text(subtitle)
                        .font(AppFont.urbanist(.medium, 10))
                        .foregroundColor(AppColors.textSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                }
            }
            Spacer(minLength: 8.scaled)
            accessoryView
        }
        .padding(.leading, 16.scaled)
        .padding(.trailing, trailingPadding)
        .frame(height: (subtitle == nil ? 56 : 70).scaled)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Dimens.cardRadius.scaled, style: .continuous))
        .contentShape(Rectangle())
    }

    @ViewBuilder
    private var accessoryView: some View {
        switch accessory {
        case .chevron:
            Image("arrow_right")
                .renderingMode(.template)
                .resizable()
                .frame(width: 5.scaled, height: 7.37.scaled)
                .foregroundColor(AppColors.textPrimary)
        case .toggle(let isOn):
            AppToggle(isOn: isOn)
                .accessibilityIdentifier("\(titleKey).toggle")
        }
    }

    private var trailingPadding: CGFloat {
        switch accessory {
        case .chevron: return 24.scaled
        case .toggle: return 16.scaled
        }
    }
}
