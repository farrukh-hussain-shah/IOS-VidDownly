import SwiftUI

struct RadioMark: View {
    let isSelected: Bool

    var body: some View {
        ZStack {
            Circle()
                .stroke(isSelected ? AppColors.primary : AppColors.textMuted, lineWidth: 1.6.scaled)
            if isSelected {
                Circle()
                    .fill(AppColors.primary)
                    .frame(width: 10.scaled, height: 10.scaled)
            }
        }
        .frame(width: 19.scaled, height: 19.scaled)
    }
}
