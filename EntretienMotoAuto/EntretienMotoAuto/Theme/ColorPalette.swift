import SwiftUI

// MARK: - Color Palette

extension Color {
    // MARK: - Orange Theme Palette (adaptive light/dark)
    static let _appBackground = Color.adaptive(
        light: Color(hex: "#F4F5F7"),
        dark:  Color(hex: "#0D1023")
    )
    static let _appSurface = Color.adaptive(
        light: Color(hex: "#FFFFFF"),
        dark:  Color(hex: "#192038")
    )
    static let _appSurfaceSecondary = Color.adaptive(
        light: Color(hex: "#E8EAF0"),
        dark:  Color(hex: "#252B40")
    )
    static let _appCardStroke = Color.adaptive(
        light: Color(hex: "#DDE0EA"),
        dark:  Color(hex: "#2E3550")
    )

    // Primary orange accent (same in both modes)
    static let _appAccent       = Color(hex: "#F5A623")
    static let _appAccentBright = Color(hex: "#FFB84E")

    // Gradient shades orange → amber
    static let _gradientStart = Color(hex: "#FFB300")
    static let _gradientEnd   = Color(hex: "#E8920F")

    static var accentGradient: LinearGradient {
        LinearGradient(
            colors: [_gradientStart, _gradientEnd],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    // Adaptive text helpers
    static let _appTextPrimary = Color.adaptive(
        light: Color(hex: "#1A1E2E"),
        dark:  Color(hex: "#FFFFFF")
    )
    static let _appTextSecondary = Color.adaptive(
        light: Color(hex: "#6B7280"),
        dark:  Color(hex: "#9CA3AF")
    )

    // MARK: - Hex Init
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }

    // MARK: - Adaptive
    static func adaptive(light: Color, dark: Color) -> Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(dark)
                : UIColor(light)
        })
    }

    // MARK: - Wear Colors
    static func wearColor(for value: Double) -> Color {
        switch value {
        case ..<0.6:  return .appSuccess
        case ..<0.85: return .appWarning
        default:      return .appDanger
        }
    }
}
