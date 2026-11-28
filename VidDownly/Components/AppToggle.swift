import SwiftUI

struct AppToggle: View {
    @Binding var isOn: Bool

    var body: some View {
        Capsule()
            .fill(isOn ? AppColors.primary : AppColors.toggleOff)
            .frame(width: 30.scaled, height: 18.scaled)
            .overlay(alignment: isOn ? .trailing : .leading) {
                Circle()
                    .fill(Color.white)
                    .frame(width: 14.scaled, height: 14.scaled)
                    .padding(2.scaled)
            }
            .animation(.easeInOut(duration: 0.15), value: isOn)
            .contentShape(Rectangle().inset(by: -8))
            .onTapGesture { isOn.toggle() }
            .accessibilityElement()
            .accessibilityAddTraits(.isButton)
            .accessibilityValue(isOn ? "on" : "off")
    }
}
