import UIKit

enum Dimens {
    static let designWidth: CGFloat = 375
    static let scale: CGFloat = UIScreen.main.bounds.width / designWidth

    static let screenPadding: CGFloat = 16
    static let cardRadius: CGFloat = 16
    static let buttonHeight: CGFloat = 50
}

extension BinaryInteger {
    var scaled: CGFloat { CGFloat(self) * Dimens.scale }
}

extension BinaryFloatingPoint {
    var scaled: CGFloat { CGFloat(self) * Dimens.scale }
}
