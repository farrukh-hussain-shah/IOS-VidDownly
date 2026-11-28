import SwiftUI

final class ToastCenter: ObservableObject {
    static let shared = ToastCenter()

    @Published private(set) var message: String?
    private var hideWork: DispatchWorkItem?

    func show(_ text: String) {
        hideWork?.cancel()
        message = text
        let work = DispatchWorkItem { [weak self] in self?.message = nil }
        hideWork = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: work)
    }
}

struct ToastHost: ViewModifier {
    @ObservedObject private var center = ToastCenter.shared

    func body(content: Content) -> some View {
        content.overlay(alignment: .bottom) {
            if let message = center.message {
                Text(message)
                    .font(AppFont.outfit(.regular, 14))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 12.scaled)
                    .padding(.vertical, 9.scaled)
                    .frame(minHeight: 38.scaled)
                    .padding(.horizontal, 24.scaled)
                    .background(AppColors.toast)
                    .clipShape(RoundedRectangle(cornerRadius: 8.scaled, style: .continuous))
                    .padding(.bottom, 28.scaled)
                    .transition(.opacity)
                    .accessibilityIdentifier("toast")
            }
        }
        .animation(.easeInOut(duration: 0.2), value: center.message)
    }
}

extension View {
    func toastHost() -> some View {
        modifier(ToastHost())
    }
}
