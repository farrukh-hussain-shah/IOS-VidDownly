import SwiftUI

struct WebsiteGrid: View {
    let websites: [Website]
    @Binding var scrollToEnd: Bool

    private let rows = [
        GridItem(.fixed(71.scaled), spacing: 15.scaled),
        GridItem(.fixed(71.scaled))
    ]

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: rows, spacing: 34.scaled) {
                    ForEach(websites) { website in
                        WebsiteItem(website: website)
                            .id(website.id)
                    }
                }
                .padding(.horizontal, 15.5.scaled)
            }
            .onChange(of: scrollToEnd) { shouldScroll in
                guard shouldScroll, let last = websites.last else { return }
                withAnimation { proxy.scrollTo(last.id, anchor: .trailing) }
                scrollToEnd = false
            }
        }
        .frame(height: 157.scaled)
        .accessibilityIdentifier("home.websites")
    }
}

private struct WebsiteItem: View {
    let website: Website

    var body: some View {
        VStack(spacing: 7.scaled) {
            Image(website.icon)
                .resizable()
                .scaledToFit()
                .frame(width: 50.scaled, height: 50.scaled)
            Text(website.name)
                .font(AppFont.urbanist(.semiBold, 10))
                .foregroundColor(.black)
                .lineLimit(1)
                .fixedSize()
        }
        .frame(width: 60.scaled, height: 71.scaled, alignment: .top)
    }
}
