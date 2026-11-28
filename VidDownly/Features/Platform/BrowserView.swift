import SwiftUI
import WebKit

struct BrowserView: View {
    let platform: Platform
    @Environment(\.dismiss) private var dismiss
    @StateObject private var browser = BrowserModel()

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12.scaled) {
                BackButton { dismiss() }
                HStack(spacing: 8.scaled) {
                    Text(browser.currentURL?.absoluteString ?? platform.homeURL.absoluteString)
                        .font(AppFont.outfit(.regular, 10))
                        .foregroundColor(AppColors.textPrimary)
                        .lineLimit(1)
                        .truncationMode(.tail)
                    Spacer(minLength: 0)
                    Button {
                        browser.reload()
                    } label: {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 12.scaled, weight: .medium))
                            .foregroundColor(AppColors.textSecondary)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("browser.reload")
                }
                .padding(.horizontal, 10.scaled)
                .frame(height: 26.scaled)
                .background(AppColors.surface)
                .clipShape(Capsule())
                .accessibilityIdentifier("browser.address")
            }
            .padding(.horizontal, 16.scaled)
            .frame(height: 37.scaled)

            ZStack(alignment: .top) {
                WebView(url: platform.homeURL, model: browser)
                if browser.isLoading {
                    ProgressView(value: browser.progress)
                        .tint(AppColors.primary)
                        .frame(height: 2)
                }
            }
            .padding(.top, 4.scaled)
        }
        .screen()
    }
}

final class BrowserModel: ObservableObject {
    @Published var currentURL: URL?
    @Published var isLoading = false
    @Published var progress = 0.0
    weak var webView: WKWebView?

    func reload() {
        webView?.reload()
    }
}

private struct WebView: UIViewRepresentable {
    let url: URL
    let model: BrowserModel

    func makeCoordinator() -> Coordinator {
        Coordinator(model: model)
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        if AppPrefs.isIncognitoEnabled {
            configuration.websiteDataStore = .nonPersistent()
        }
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        context.coordinator.observe(webView)
        model.webView = webView
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        private let model: BrowserModel
        private var observations: [NSKeyValueObservation] = []

        init(model: BrowserModel) {
            self.model = model
        }

        func observe(_ webView: WKWebView) {
            observations = [
                webView.observe(\.estimatedProgress) { [weak self] view, _ in
                    DispatchQueue.main.async { self?.model.progress = view.estimatedProgress }
                },
                webView.observe(\.isLoading) { [weak self] view, _ in
                    DispatchQueue.main.async { self?.model.isLoading = view.isLoading }
                },
                webView.observe(\.url) { [weak self] view, _ in
                    DispatchQueue.main.async { self?.model.currentURL = view.url }
                }
            ]
        }
    }
}
