//
//  Components.swift
//  AIGoalTracker
//
//  Shared, reusable UI primitives.
//

import SwiftUI

// MARK: - Card container
struct Card<Content: View>: View {
    var padding: CGFloat = Spacing.md
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.surfaceContainerLowest)
            .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
            .cardShadow()
    }
}

// MARK: - App Header (avatar + name + bell)
struct AppHeader: View {
    var name: String

    var body: some View {
        HStack(spacing: Spacing.sm) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 32, height: 32)
                .foregroundStyle(Theme.outlineVariant)
                .background(Theme.surfaceContainer)
                .clipShape(Circle())
            Text(name)
                .font(AppFont.h3())
                .foregroundStyle(Theme.onSurface)
            Spacer()
            Button {
                // Notifications
            } label: {
                Image(systemName: "bell.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.primary)
            }
        }
        .padding(.horizontal, Spacing.containerMargin)
        .padding(.vertical, Spacing.sm)
        .background(
            Theme.background
                .overlay(
                    Rectangle()
                        .fill(Theme.outlineVariant.opacity(0.5))
                        .frame(height: 0.5),
                    alignment: .bottom
                )
        )
    }
}

// MARK: - Progress Bar (pill)
struct AppProgressBar: View {
    var value: Double // 0...1
    var height: CGFloat = 8
    var fill: Color = Theme.primary
    var track: Color = Theme.surfaceContainer

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(track)
                Capsule()
                    .fill(fill)
                    .frame(width: max(0, min(1, value)) * geo.size.width)
            }
        }
        .frame(height: height)
    }
}

// MARK: - Category Chip
struct CategoryChip: View {
    var category: GoalCategory
    var compact: Bool = false

    var body: some View {
        Text(category.rawValue)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(Theme.onSurfaceVariant)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(category.background)
            .clipShape(Capsule())
    }
}

// MARK: - Primary Button
struct PrimaryButton: View {
    var title: String
    var systemImage: String? = nil
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.sm) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 14, weight: .semibold))
                }
            }
            .foregroundStyle(Theme.onPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Theme.primary)
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Secondary (ghost) button
struct SecondaryButton: View {
    var title: String
    var systemImage: String? = nil
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.sm) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .font(.system(size: 14, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundStyle(Theme.primary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Theme.surfaceContainerLowest)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                    .stroke(Theme.outlineVariant, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Custom Circular Checkbox
struct CircleCheckbox: View {
    var isChecked: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .stroke(isChecked ? Theme.primary : Theme.outlineVariant, lineWidth: 2)
                    .frame(width: 24, height: 24)
                if isChecked {
                    Circle()
                        .fill(Theme.primary)
                        .frame(width: 24, height: 24)
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Section Title
struct SectionTitle: View {
    var title: String
    var trailing: AnyView? = nil

    var body: some View {
        HStack {
            Text(title).styleH2()
            Spacer()
            if let trailing { trailing }
        }
    }
}

// MARK: - Tag-style label
struct TagLabel: View {
    var text: String
    var color: Color = Theme.primaryFixed
    var textColor: Color = Theme.primary

    var body: some View {
        Text(text)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(textColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(color)
            .clipShape(Capsule())
    }
}

// MARK: - Goal Card (Goals list)
struct GoalCard: View {
    var goal: Goal

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack(alignment: .top) {
                    ZStack {
                        RoundedRectangle(cornerRadius: Radius.md)
                            .fill(goal.category.background)
                            .frame(width: 40, height: 40)
                        Image(systemName: goal.category.sfSymbol)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(goal.category.iconTint)
                    }
                    Spacer()
                    CategoryChip(category: goal.category)
                }

                Text(goal.title).styleH3()

                HStack {
                    Text("\(Int(goal.progress * 100))% Complete")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Theme.onSurfaceVariant)
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12, weight: .medium))
                        Text(goal.dueDate.shortMonthDay)
                            .font(.system(size: 13, weight: .medium))
                    }
                    .foregroundStyle(Theme.onSurfaceVariant)
                }

                AppProgressBar(value: goal.progress,
                               fill: goal.progress >= 0.9 ? Theme.success : Theme.primary)
            }
        }
    }
}

// MARK: - Date helpers
extension Date {
    var shortMonthDay: String {
        let f = DateFormatter()
        f.dateFormat = "MMM d"
        return f.string(from: self)
    }
    var longMonthDayYear: String {
        let f = DateFormatter()
        f.dateFormat = "MMMM d, yyyy"
        return f.string(from: self)
    }
}
