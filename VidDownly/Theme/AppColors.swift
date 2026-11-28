import SwiftUI

enum AppColors {
    static let primary = Color(hex: 0xEB6F4D)
    static let primaryLight = Color(hex: 0xEB6F4D, alpha: 0.1)
    static let primaryStroke = Color(hex: 0xEB6F4D, alpha: 0.15)
    static let textPrimary = Color(hex: 0x222222)
    static let textSecondary = Color(hex: 0x666666)
    static let textMuted = Color(hex: 0x999999)
    static let textBody = Color(hex: 0x222222, alpha: 0.7)
    static let background = Color.white
    static let surface = Color(hex: 0xF5F5F5)
    static let flagBackground = Color(hex: 0xEEEEEE)
    static let toggleOff = Color(hex: 0x999999)
    static let tabBorder = Color(hex: 0xEB2F11, alpha: 0.06)
    static let adBadge = Color(hex: 0xFFA800)
    static let upgradeText = Color(hex: 0x3C2015)
    static let floatingButton = Color(hex: 0x222222)
    static let toast = Color(hex: 0xEB6F4D, alpha: 0.85)
    static let danger = Color(hex: 0xDD2828)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}
