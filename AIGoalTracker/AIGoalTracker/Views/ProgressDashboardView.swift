//
//  ProgressDashboardView.swift
//  AIGoalTracker
//

import SwiftUI

struct ProgressDashboardView: View {
    @EnvironmentObject var store: GoalStore

    private let activity = SampleData.weeklyActivity

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: "Progress")
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        Card { tasksCompletedSection }
                        HStack(spacing: Spacing.gutter) {
                            Card {
                                statTile(
                                    label: "CONSISTENCY",
                                    value: "92%",
                                    trailing: "↑4%",
                                    valueColor: Theme.success,
                                    trailingColor: Theme.success
                                )
                            }
                            Card {
                                statTile(
                                    label: "GOAL PROGRESS",
                                    value: "68%",
                                    trailing: "on track",
                                    valueColor: Theme.tertiary,
                                    trailingColor: Theme.onSurfaceVariant
                                )
                            }
                        }
                        Card { weeklyChart }
                        aiInsightCard
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack {
                                Text("Categories").styleH2()
                                Spacer()
                                Button("See all") {}
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(Theme.primary)
                            }
                            Card { categoryRow(label: "HEALTH", title: "Daily Exercise",
                                                trailing: "12d remaining",
                                                progress: 0.6,
                                                fill: Theme.primary,
                                                badgeColor: Theme.Category.healthBG) }
                            Card { categoryRow(label: "FINANCE", title: "Savings Target",
                                                trailing: "Completed",
                                                progress: 1.0,
                                                fill: Theme.success,
                                                badgeColor: Theme.Category.financeBG) }
                        }
                    }
                    .padding(.horizontal, Spacing.containerMargin)
                    .padding(.top, Spacing.md)
                    .padding(.bottom, Spacing.xl)
                }
            }
        }
        .navigationBarHidden(true)
    }

    private var tasksCompletedSection: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("TASKS COMPLETED")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(0.6)
                    .foregroundStyle(Theme.onSurfaceVariant)
                Text("84")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(Theme.primary)
            }
            Spacer()
            ZStack {
                Circle().fill(Theme.surfaceContainerLow)
                    .frame(width: 44, height: 44)
                Image(systemName: "checkmark.circle")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Theme.primary)
            }
        }
    }

    private func statTile(label: String, value: String, trailing: String,
                          valueColor: Color, trailingColor: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.onSurfaceVariant)
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(value)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(valueColor)
                Text(trailing)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(trailingColor)
            }
        }
    }

    private var weeklyChart: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                Text("Weekly Activity").styleH3()
                Spacer()
                TagLabel(text: "Last 7 Days",
                         color: Theme.surfaceContainer,
                         textColor: Theme.onSurfaceVariant)
            }
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(activity) { day in
                    VStack(spacing: 6) {
                        ZStack(alignment: .bottom) {
                            // Secondary (lighter) bar
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(Theme.primaryFixed)
                                .frame(width: 28, height: max(8, day.secondary * 140))
                                .offset(x: 8)
                            // Primary bar
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(Theme.primary)
                                .frame(width: 28, height: max(8, day.primary * 140))
                                .offset(x: -8)
                        }
                        .frame(height: 140)
                        Text(day.dayLabel)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(Theme.onSurfaceVariant)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }

    private var aiInsightCard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(spacing: Spacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white.opacity(0.18))
                        .frame(width: 32, height: 32)
                    Image(systemName: "sparkles")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                }
                Text("AI Progress Insight")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
            }
            Text("Manoj, your momentum is peaking on Thursdays. You are most productive between 9 AM and 11 AM. If you shift your high-focus tasks to this window, you could reach your \"Finance\" goal 4 days earlier than projected.")
                .font(AppFont.bodySm())
                .foregroundStyle(.white.opacity(0.92))
                .lineSpacing(2)
            Button {} label: {
                Text("View Detailed Forecast")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.primary)
                    .padding(.horizontal, Spacing.md)
                    .padding(.vertical, 10)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.md))
            }
            .buttonStyle(.plain)
        }
        .padding(Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.primary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
        .cardShadow()
    }

    private func categoryRow(label: String, title: String, trailing: String,
                             progress: Double, fill: Color, badgeColor: Color) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack(spacing: Spacing.sm) {
                Text(label)
                    .font(.system(size: 10, weight: .bold))
                    .tracking(0.6)
                    .foregroundStyle(Theme.onSurfaceVariant)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(badgeColor)
                    .clipShape(RoundedRectangle(cornerRadius: 4))
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.onSurface)
                Spacer()
                Text(trailing)
                    .font(.system(size: 12))
                    .foregroundStyle(Theme.onSurfaceVariant)
            }
            AppProgressBar(value: progress, fill: fill)
        }
    }
}

#Preview {
    NavigationStack { ProgressDashboardView() }
        .environmentObject(GoalStore())
}
