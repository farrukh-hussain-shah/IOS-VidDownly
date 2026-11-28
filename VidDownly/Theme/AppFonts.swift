import SwiftUI

enum FontWeight: String {
    case regular = "Regular"
    case medium = "Medium"
    case semiBold = "SemiBold"
    case bold = "Bold"
}

enum AppFont {
    static func urbanist(_ weight: FontWeight, _ size: CGFloat) -> Font {
        .custom("Urbanist-\(weight.rawValue)", fixedSize: size.scaled)
    }

    static func outfit(_ weight: FontWeight, _ size: CGFloat) -> Font {
        .custom("Outfit-\(weight.rawValue)", fixedSize: size.scaled)
    }
}
