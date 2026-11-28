import SwiftUI
import UIKit

struct GenerateView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var model: GenerateViewModel
    @FocusState private var isCaptionFocused: Bool

    init(kind: GenerateKind, platform: Platform) {
        _model = StateObject(wrappedValue: GenerateViewModel(kind: kind, platform: platform))
    }

    private var title: String {
        (model.kind == .tags ? "generate_title_tags" : "generate_title_posts").localized(model.platform.title)
    }

    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: title, showsDivider: false) { dismiss() }
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("caption_question".localized(model.platform.title))
                        .font(AppFont.outfit(.medium, 12))
                        .foregroundColor(AppColors.textPrimary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                        .onTapGesture { isCaptionFocused = false }
                        .padding(.top, 22.scaled)
                    content
                        .padding(.top, 10.scaled)
                }
                .padding(.horizontal, 16.scaled)
                .padding(.bottom, 24.scaled)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .animation(.easeInOut(duration: 0.25), value: model.state)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("done".localized) { isCaptionFocused = false }
            }
        }
        .screen()
    }

    @ViewBuilder
    private var content: some View {
        switch model.state {
        case .input:
            inputContent
        case .generating:
            VStack(spacing: 0) {
                GeneratingSkeleton()
                resultActions(text: nil)
                    .padding(.top, 143.scaled)
            }
        case .result(let generated):
            VStack(spacing: 0) {
                ResultCard(content: generated, onRegenerate: model.generate)
                resultActions(text: generated.plainText)
                    .padding(.top, 143.scaled)
            }
        }
    }

    private var inputContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            CaptionEditor(text: $model.caption, isFocused: $isCaptionFocused)

            Text("select_tone".localized)
                .font(AppFont.outfit(.medium, 12))
                .foregroundColor(AppColors.textPrimary)
                .padding(.top, 15.scaled)

            ToneGrid(selection: $model.tone)
                .padding(.top, 10.scaled)

            Button {
                isCaptionFocused = false
                model.generate()
            } label: {
                Text((model.kind == .tags ? "generate_tags" : "generate_posts").localized)
                    .font(AppFont.outfit(.regular, 16))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60.scaled)
                    .background(AppColors.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
                    .opacity(model.canGenerate ? 1 : 0.25)
            }
            .buttonStyle(.plain)
            .disabled(!model.canGenerate)
            .padding(.top, 41.scaled)
            .accessibilityIdentifier("generate.button")
        }
    }

    private func resultActions(text: String?) -> some View {
        VStack(spacing: 16.scaled) {
            Button {
                guard let text else { return }
                UIPasteboard.general.string = text
                ToastCenter.shared.show("copied".localized)
            } label: {
                HStack(spacing: 10.scaled) {
                    Image("ic_copy")
                        .resizable()
                        .frame(width: 16.scaled, height: 16.scaled)
                    Text((model.kind == .tags ? "copy_tags" : "copy_post").localized)
                        .font(AppFont.outfit(.regular, 16))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50.scaled)
                .background(AppColors.primary)
                .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("generate.copy")

            ShareLink(item: text ?? "") {
                HStack(spacing: 10.scaled) {
                    Image("ic_share")
                        .resizable()
                        .frame(width: 14.scaled, height: 16.scaled)
                    Text("share".localized)
                        .font(AppFont.outfit(.regular, 16))
                        .foregroundColor(AppColors.textPrimary)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 50.scaled)
                .background(AppColors.primaryLight.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16.scaled, style: .continuous)
                        .stroke(AppColors.primary, lineWidth: 1.5)
                )
            }
            .buttonStyle(.plain)
            .disabled(text == nil)
            .accessibilityIdentifier("generate.share")
        }
    }
}

private struct CaptionEditor: View {
    @Binding var text: String
    var isFocused: FocusState<Bool>.Binding

    var body: some View {
        ZStack(alignment: .topLeading) {
            TextEditor(text: $text)
                .focused(isFocused)
                .font(AppFont.outfit(.regular, 12))
                .foregroundColor(AppColors.textPrimary)
                .scrollContentBackground(.hidden)
                .padding(.horizontal, 7.scaled)
                .padding(.vertical, 8.scaled)
                .accessibilityIdentifier("generate.caption")
            if text.isEmpty {
                Text("write_something".localized)
                    .font(AppFont.outfit(.regular, 12))
                    .foregroundColor(AppColors.textMuted)
                    .padding(.horizontal, 12.scaled)
                    .padding(.top, 16.scaled)
                    .allowsHitTesting(false)
            }
        }
        .frame(height: 128.scaled)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
    }
}

private struct ToneGrid: View {
    @Binding var selection: Tone?

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 14.5.scaled), count: 3)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 14.scaled) {
            ForEach(Tone.all) { tone in
                ToneChip(tone: tone, isSelected: selection == tone)
                    .onTapGesture { selection = tone }
                    .accessibilityIdentifier("tone.\(tone.id)")
            }
        }
    }
}

private struct ToneChip: View {
    let tone: Tone
    let isSelected: Bool

    var body: some View {
        let color = isSelected ? AppColors.primary : AppColors.textSecondary
        HStack(spacing: 8.scaled) {
            Image(tone.icon)
                .renderingMode(.template)
                .resizable()
                .frame(width: 20.scaled, height: 20.scaled)
            Text(tone.name)
                .font(AppFont.outfit(.regular, 12))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .foregroundColor(color)
        .frame(maxWidth: .infinity)
        .frame(height: 40.scaled)
        .background(isSelected ? Color.white : AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 10.scaled, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 10.scaled, style: .continuous)
                .stroke(AppColors.primary, lineWidth: isSelected ? 1 : 0)
        )
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

private struct GeneratingSkeleton: View {
    @State private var isDimmed = false

    var body: some View {
        Image("ic_generate")
            .resizable()
            .scaledToFit()
            .frame(maxWidth: .infinity)
            .opacity(isDimmed ? 0.45 : 1)
            .animation(.easeInOut(duration: 0.7).repeatForever(autoreverses: true), value: isDimmed)
            .onAppear { isDimmed = true }
            .accessibilityElement()
            .accessibilityIdentifier("generate.loading")
    }
}

private struct ResultCard: View {
    let content: GeneratedContent
    let onRegenerate: () -> Void

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 14.scaled) {
                Text(content.intro)
                    .font(AppFont.outfit(.regular, 12))
                    .foregroundColor(AppColors.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
                VStack(alignment: .leading, spacing: 3.scaled) {
                    ForEach(content.items, id: \.self) { item in
                        HStack(alignment: .firstTextBaseline, spacing: 8.scaled) {
                            Text("·")
                            Text(item)
                        }
                        .font(AppFont.outfit(.regular, 12))
                        .foregroundColor(AppColors.primary)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12.scaled)
            .padding(.bottom, 30.scaled)
        }
        .frame(height: 206.scaled)
        .overlay(alignment: .bottomTrailing) {
            regenerateButton
                .padding(12.scaled)
        }
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
    }

    private var regenerateButton: some View {
        Button(action: onRegenerate) {
            HStack(spacing: 6.scaled) {
                Image("ic_generate_again")
                    .resizable()
                    .frame(width: 14.scaled, height: 14.scaled)
                Text("regenerate".localized)
                    .font(AppFont.outfit(.regular, 12))
                    .foregroundColor(AppColors.primary)
            }
            .padding(.horizontal, 10.scaled)
            .frame(height: 26.scaled)
            .background(AppColors.primaryLight)
            .clipShape(RoundedRectangle(cornerRadius: 8.scaled, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 8.scaled, style: .continuous)
                    .stroke(AppColors.primaryStroke, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("generate.regenerate")
    }
}
