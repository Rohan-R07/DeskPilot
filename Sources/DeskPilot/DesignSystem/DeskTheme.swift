import SwiftUI

enum DeskTheme {
    // Pure black & dark charcoal surfaces
    static let background = Color(hex: 0x000000)
    static let surfaceLow = Color(hex: 0x0A0A0C)
    static let surface = Color(hex: 0x111114)
    static let surfaceHigh = Color(hex: 0x1A1A1F)
    static let surfaceHighest = Color(hex: 0x24242B)
    static let outlineVariant = Color(hex: 0x2E2E36)

    // Restrained neon accents
    static let primary = Color(hex: 0x00E5FF)      // Electric neon cyan
    static let secondary = Color(hex: 0xFFFFFF)    // Crisp pure white
    static let tertiary = Color(hex: 0xFFD60A)     // Neon amber

    // Semantic neon status
    static let success = Color(hex: 0x00FF87)      // Neon green
    static let warning = Color(hex: 0xFFD60A)      // Neon amber
    static let error = Color(hex: 0xFF3B5C)        // Neon red

    // Text
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: 0x9A9AA2)

    // Spacing
    static let gutterXS: CGFloat = 4
    static let gutterSM: CGFloat = 8
    static let gutterMD: CGFloat = 12
    static let gutterLG: CGFloat = 16
    static let gutterXL: CGFloat = 24

    // Radii
    static let radiusSM: CGFloat = 4
    static let radiusButton: CGFloat = 8
    static let radiusCard: CGFloat = 12
    static let radiusPanel: CGFloat = 16
}

extension Color {
    init(hex: UInt32, opacity: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: opacity)
    }
}
