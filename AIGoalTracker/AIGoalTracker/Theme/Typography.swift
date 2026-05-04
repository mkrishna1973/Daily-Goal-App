//
//  Typography.swift
//  AIGoalTracker
//
//  Type scale modeled after the DESIGN.md spec (Inter / SF-style).
//  Falls back to the system font if Inter is not bundled.
//

import SwiftUI

enum AppFont {
    static func h1() -> Font { .system(size: 30, weight: .bold, design: .default) }
    static func h2() -> Font { .system(size: 22, weight: .semibold, design: .default) }
    static func h3() -> Font { .system(size: 18, weight: .semibold, design: .default) }
    static func bodyLg() -> Font { .system(size: 16, weight: .regular, design: .default) }
    static func bodySm() -> Font { .system(size: 14, weight: .regular, design: .default) }
    static func labelCaps() -> Font { .system(size: 12, weight: .semibold, design: .default) }
}

extension Text {
    func styleH1() -> some View {
        self.font(AppFont.h1())
            .foregroundStyle(Theme.onSurface)
            .tracking(-0.6) // approximate -0.02em
    }
    func styleH2() -> some View {
        self.font(AppFont.h2())
            .foregroundStyle(Theme.onSurface)
            .tracking(-0.22)
    }
    func styleH3() -> some View {
        self.font(AppFont.h3())
            .foregroundStyle(Theme.onSurface)
    }
    func styleBody() -> some View {
        self.font(AppFont.bodyLg())
            .foregroundStyle(Theme.onSurfaceVariant)
    }
    func styleBodySm() -> some View {
        self.font(AppFont.bodySm())
            .foregroundStyle(Theme.onSurfaceVariant)
    }
    func styleLabelCaps() -> some View {
        self.font(AppFont.labelCaps())
            .foregroundStyle(Theme.primary)
            .tracking(0.6)
            .textCase(.uppercase)
    }
}
