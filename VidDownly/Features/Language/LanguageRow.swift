import SwiftUI

struct LanguageRow: View {
    let language: AppLanguage
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 16.scaled) {
            Image(language.flag)
                .resizable()
                .frame(width: 50.scaled, height: 50.scaled)
                .background(isSelected ? AppColors.primaryLight : AppColors.flagBackground)
                .clipShape(RoundedRectangle(cornerRadius: 13.scaled, style: .continuous))

            VStack(alignment: .leading, spacing: 5.scaled) {
                Text(language.title)
                    .font(AppFont.outfit(.semiBold, 14))
                    .foregroundColor(AppColors.textPrimary)
                Text(language.subtitle)
                    .font(AppFont.outfit(.medium, 10))
                    .foregroundColor(AppColors.textSecondary)
            }
            Spacer(minLength: 0)
            RadioMark(isSelected: isSelected)
        }
        .padding(.leading, 16.scaled)
        .padding(.trailing, 22.scaled)
        .frame(height: 70.scaled)
        .background(isSelected ? AppColors.primaryLight : AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16.scaled, style: .continuous)
                .stroke(AppColors.primary, lineWidth: isSelected ? 1.5.scaled : 0)
        )
        .contentShape(Rectangle())
    }
}
