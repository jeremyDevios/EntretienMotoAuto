import SwiftUI

// MARK: - App Theme Constants

enum AppTheme {
    // Corner Radii
    static let cornerRadiusCard: CGFloat   = 20
    static let cornerRadiusButton: CGFloat = 14
    static let cornerRadiusSmall: CGFloat  = 10
    static let cornerRadiusPill: CGFloat   = 999

    // Spacing
    static let spacingXS: CGFloat  = 4
    static let spacingSM: CGFloat  = 8
    static let spacingMD: CGFloat  = 16
    static let spacingLG: CGFloat  = 24
    static let spacingXL: CGFloat  = 32

    // Icon sizes
    static let iconSmall: CGFloat  = 16
    static let iconMedium: CGFloat = 24
    static let iconLarge: CGFloat  = 32

    // Animations
    static let animationDefault = Animation.spring(response: 0.4, dampingFraction: 0.75)
    static let animationFast    = Animation.spring(response: 0.25, dampingFraction: 0.8)
    static let animationSlow    = Animation.spring(response: 0.6, dampingFraction: 0.7)

    // FAB (Floating Action Button)
    static let fabSize: CGFloat    = 56
    static let fabBottomPad: CGFloat = 24

    // Tab bar
    static let tabBarHeight: CGFloat = 82
}
