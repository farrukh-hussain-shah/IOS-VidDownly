import SwiftUI

struct HowToCarousel: View {
    let images: [String]
    @State private var page = 0

    var body: some View {
        VStack(spacing: 17.scaled) {
            TabView(selection: $page) {
                ForEach(Array(images.enumerated()), id: \.offset) { index, image in
                    Image(image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 343.scaled, height: 280.scaled)
                        .clipShape(RoundedRectangle(cornerRadius: 20.scaled, style: .continuous))
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 280.scaled)
            PageIndicator(count: images.count, index: page)
        }
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("howTo.carousel")
    }
}

struct HowToDownloadSheet: View {
    var images = Platform.facebook.howToImages

    var body: some View {
        VStack(alignment: .leading, spacing: 18.scaled) {
            HowToHeader()
            HowToCarousel(images: images)
        }
        .padding(.horizontal, 16.scaled)
        .padding(.top, 24.scaled)
        .presentationDetents([.height(420.scaled)])
        .presentationDragIndicator(.visible)
    }
}

struct HowToHeader: View {
    var body: some View {
        HStack(spacing: 10.scaled) {
            Image("ic_question")
                .resizable()
                .frame(width: 20.scaled, height: 20.scaled)
            Text("how_to_download".localized)
                .font(AppFont.outfit(.medium, 16))
                .foregroundColor(AppColors.textPrimary)
        }
    }
}
