//
//  Theme.swift
//  AIGoalTracker
//
//  Design tokens converted from the iOS-Inspired Goal Tracker DESIGN.md spec.
//

import SwiftUI

// MARK: - Color helper
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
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
}

// MARK: - Theme
enum Theme {
    // Surfaces
    static let background = Color(hex: "#F9F9FF")
    static let surface = Color(hex: "#F9F9FF")
    static let surfaceContainerLowest = Color.white
    static let surfaceContainerLow = Color(hex: "#F2F3FD")
    static let surfaceContainer = Color(hex: "#ECEDF7")
    static let surfaceContainerHigh = Color(hex: "#E6E7F2")
    static let surfaceContainerHighest = Color(hex: "#E1E2EC")

    // On-surface
    static let onSurface = Color(hex: "#191B23")
    static let onSurfaceVariant = Color(hex: "#424754")
    static let outline = Color(hex: "#727785")
    static let outlineVariant = Color(hex: "#C2C6D6")

    // Primary
    static let primary = Color(hex: "#0058BE")
    static let primaryStrong = Color(hex: "#005AC2")
    static let onPrimary = Color.white
    static let primaryContainer = Color(hex: "#2170E4")
    static let primaryFixed = Color(hex: "#D8E2FF")

    // Success / Secondary
    static let success = Color(hex: "#006E2F")
    static let successContainer = Color(hex: "#6BFF8F")
    static let onSuccess = Color.white

    // Tertiary (warm)
    static let tertiary = Color(hex: "#924700")
    static let tertiaryContainer = Color(hex: "#FFDCC6")

    // Error
    static let error = Color(hex: "#BA1A1A")
    static let errorContainer = Color(hex: "#FFDAD6")

    // Category accents (subtle 10% backgrounds + strong text)
    enum Category {
        static let healthBG = Color(hex: "#E1E2EC")
        static let financeBG = Color(hex: "#FFE6D6")
        static let personalBG = Color(hex: "#E0F2E5")
        static let skillsBG = Color(hex: "#E1E9FA")
        static let nutritionBG = Color(hex: "#FFF4D6")
        static let exerciseBG = Color(hex: "#E1E9FA")
        static let mindfulnessBG = Color(hex: "#EDE6F8")
    }
}

// MARK: - Spacing
enum Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let containerMargin: CGFloat = 20
    static let gutter: CGFloat = 12
}

// MARK: - Radius
enum Radius {
    static let sm: CGFloat = 4
    static let md: CGFloat = 8
    static let lg: CGFloat = 12
    static let xl: CGFloat = 16
    static let xxl: CGFloat = 24
    static let pill: CGFloat = 9999
}

// MARK: - Shadows
struct CardShadow: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: Color.black.opacity(0.05), radius: 12, x: 0, y: 4)
    }
}

struct ModalShadow: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: Color.black.opacity(0.10), radius: 25, x: 0, y: 10)
    }
}

extension View {
    func cardShadow() -> some View { modifier(CardShadow()) }
    func modalShadow() -> some View { modifier(ModalShadow()) }
}
