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

    private var previewLanguage: AppLanguage {
        selected ?? .english
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            previewText("select_your_preferred_language")
                .font(AppFont.outfit(.medium, 14))
                .foregroundColor(AppColors.textSecondary)
                .lineSpacing(1.scaled)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 16.scaled)
                .padding(.top, 8.scaled)
                .accessibilityIdentifier("language.subtitle")
            languageList
        }
        .animation(.easeInOut(duration: 0.25), value: selected)
        .screen()
    }

    private var header: some View {
        HStack(spacing: 12.scaled) {
            if mode == .settings {
                BackButton { dismiss() }
            }
            previewText("choose_the_language")
                .font(AppFont.outfit(.semiBold, 18))
                .foregroundColor(AppColors.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .offset(y: -2.scaled)
                .accessibilityIdentifier("language.title")
            Spacer(minLength: 8.scaled)
            doneButton
        }
        .padding(.horizontal, 16.scaled)
        .padding(.top, 6.scaled)
    }

    private var doneButton: some View {
        Button(action: confirm) {
            previewText("done")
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
            .padding(.top, 14.scaled)
            .padding(.bottom, 24.scaled)
        }
    }

    private func previewText(_ key: String) -> some View {
        Text(localization.text(key, in: previewLanguage))
            .id("\(key).\(previewLanguage.rawValue)")
            .transition(.opacity)
    }

    private func confirm() {
        guard let selected else { return }
        if mode == .firstLaunch {
            router.finishLanguage()
        }
        withAnimation(.easeInOut(duration: 0.3)) {
            localization.apply(selected)
        }
    }
}
