import SwiftUI
import UIKit

struct PlatformView: View {
    let platform: Platform
    @Environment(\.dismiss) private var dismiss
    @State private var link = ""
    @State private var isFetching = false
    @FocusState private var isLinkFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            TopBar(title: platform.title, trailingIcon: platform.icon, showsDivider: false) { dismiss() }
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 17.scaled) {
                    browseButton
                        .padding(.top, 9.scaled)
                    linkBox
                    generateRow
                    HowToHeader()
                        .padding(.top, 1.scaled)
                    HowToCarousel(images: platform.howToImages)
                }
                .padding(.horizontal, 16.scaled)
                .padding(.bottom, 24.scaled)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .overlay {
            if isFetching {
                LoadingDialog(title: "fetching_video".localized)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isFetching)
        .screen()
    }

    private var browseButton: some View {
        NavigationLink(value: MainDestination.browser(platform)) {
            HStack(spacing: 10.scaled) {
                Image(platform.icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24.scaled, height: 24.scaled)
                    .clipShape(RoundedRectangle(cornerRadius: 6.scaled, style: .continuous))
                Text("browse_platform".localized(platform.title))
                    .font(AppFont.outfit(.regular, 16))
                    .foregroundColor(AppColors.textPrimary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50.scaled)
            .background(AppColors.primaryLight.opacity(0.6))
            .clipShape(RoundedRectangle(cornerRadius: 12.scaled, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12.scaled, style: .continuous)
                    .stroke(AppColors.primary, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("platform.browse")
    }

    private var linkBox: some View {
        VStack(spacing: 16.scaled) {
            TextField("", text: $link, prompt: Text("paste_link_hint".localized).foregroundColor(AppColors.textMuted))
                .font(AppFont.outfit(.regular, 12))
                .foregroundColor(AppColors.textPrimary)
                .keyboardType(.URL)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .focused($isLinkFocused)
                .padding(.horizontal, 16.scaled)
                .frame(height: 46.scaled)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12.scaled, style: .continuous))
                .accessibilityIdentifier("platform.linkField")

            HStack(spacing: 16.scaled) {
                LinkActionButton(title: "paste_link".localized, isPrimary: false, action: pasteLink)
                    .accessibilityIdentifier("platform.pasteLink")
                LinkActionButton(title: "download_action".localized, isPrimary: true, action: download)
                    .accessibilityIdentifier("platform.download")
            }
        }
        .padding(16.scaled)
        .background(AppColors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 16.scaled, style: .continuous))
    }

    private var generateRow: some View {
        HStack(spacing: 16.scaled) {
            GenerateEntryButton(title: "generate_tags".localized, destination: .generate(.tags, platform))
                .accessibilityIdentifier("platform.generateTags")
            GenerateEntryButton(title: "generate_posts".localized, destination: .generate(.posts, platform))
                .accessibilityIdentifier("platform.generatePosts")
        }
    }

    private func pasteLink() {
        guard let text = UIPasteboard.general.string, !text.isEmpty else {
            ToastCenter.shared.show("toast_clipboard_empty".localized)
            return
        }
        link = text
    }

    private func download() {
        isLinkFocused = false
        let trimmed = link.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            ToastCenter.shared.show("toast_enter_url".localized)
            return
        }
        guard platform.accepts(trimmed) else {
            ToastCenter.shared.show("toast_invalid_platform_url".localized(platform.title))
            return
        }
        isFetching = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            isFetching = false
            ToastCenter.shared.show("toast_demo_download".localized)
        }
    }
}

private struct LinkActionButton: View {
    let title: String
    let isPrimary: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFont.outfit(.regular, 12))
                .foregroundColor(isPrimary ? .white : AppColors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 42.scaled)
                .background(isPrimary ? AppColors.primary : Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12.scaled, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private struct GenerateEntryButton: View {
    let title: String
    let destination: MainDestination

    var body: some View {
        NavigationLink(value: destination) {
            HStack(spacing: 8.scaled) {
                Text("#")
                    .font(AppFont.outfit(.medium, 13))
                    .foregroundColor(AppColors.primary)
                Text(title)
                    .font(AppFont.outfit(.regular, 12))
                    .foregroundColor(AppColors.textPrimary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 42.scaled)
            .background(Color.white)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(AppColors.primaryStroke, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
