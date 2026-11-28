import SwiftUI

struct PageIndicator: View {
    let count: Int
    let index: Int

    var body: some View {
        HStack(spacing: 10.scaled) {
            ForEach(0..<count, id: \.self) { position in
                Capsule()
                    .fill(position == index ? AppColors.primary : AppColors.primaryLight)
                    .frame(width: (position == index ? 20 : 10).scaled, height: 10.scaled)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: index)
    }
}
