import SwiftUI

struct LanguageView: View {
    enum Mode {
        case firstLaunch
        case settings
    }

    let mode: Mode
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var localization: LocalizationManager
    @Environment(\.dismiss) private var dismiss
    @State private var selected: AppLanguage?

    init(mode: Mode) {
        self.mode = mode
        _selected = State(initialValue: AppPrefs.isLanguageSelected ? LocalizationManager.shared.language : nil)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            Text("select_your_preferred_language".localized)
                .font(AppFont.outfit(.medium, 14))
                .foregroundColor(AppColors.textSecondary)
                .lineSpacing(1.scaled)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 16.scaled)
                .padding(.top, 8.scaled)
            languageList
        }
        .overlay(alignment: .bottom) {
            NativeAdCard(actionOpacity: 0.65)
                .padding(.horizontal, 16.scaled)
                .padding(.bottom, -17.scaled)
        }
        .screen()
        .accessibilityIdentifier("screen.language")
    }

    private var header: some View {
        HStack(spacing: 12.scaled) {
            if mode == .settings {
                BackButton { dismiss() }
            }
            Text("choose_the_language".localized)
                .font(AppFont.outfit(.semiBold, 18))
                .foregroundColor(AppColors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 8.scaled)
            doneButton
        }
        .padding(.horizontal, 16.scaled)
        .padding(.top, 6.scaled)
    }

    private var doneButton: some View {
        Button(action: confirm) {
            Text("done".localized)
                .font(AppFont.urbanist(.medium, 12))
                .foregroundColor(.white)
                .padding(.horizontal, 12.scaled)
                .frame(minWidth: 62.scaled, minHeight: 28.scaled)
                .background(AppColors.primary)
                .clipShape(RoundedRectangle(cornerRadius: 8.scaled, style: .continuous))
                .opacity(selected == nil ? 0.2 : 1)
        }
        .buttonStyle(.plain)
        .disabled(selected == nil)
        .accessibilityIdentifier("language.done")
    }

    private var languageList: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 13.scaled) {
                ForEach(AppLanguage.allCases) { language in
                    Button {
                        selected = language
                    } label: {
                        LanguageRow(language: language, isSelected: selected == language)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("language.\(language.rawValue)")
                }
            }
            .padding(.horizontal, 16.scaled)
            .padding(.top, 17.scaled)
            .padding(.bottom, 150.scaled)
        }
    }

    private func confirm() {
        guard let selected else { return }
        if mode == .firstLaunch {
            router.finishLanguage()
        }
        localization.apply(selected)
    }
}
