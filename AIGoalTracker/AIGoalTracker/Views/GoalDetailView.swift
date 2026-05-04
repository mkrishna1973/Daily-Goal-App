//
//  GoalDetailView.swift
//  AIGoalTracker
//

import SwiftUI

struct GoalDetailView: View {
    @EnvironmentObject var store: GoalStore
    var goal: Goal

    private var liveGoal: Goal {
        store.goals.first(where: { $0.id == goal.id }) ?? goal
    }

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.lg) {
                        header
                        progressCard
                        milestonesSection
                        weeklyPlanSection
                        PrimaryButton(title: "Regenerate Plan ✨") {}
                            .padding(.top, Spacing.sm)
                    }
                    .padding(.horizontal, Spacing.containerMargin)
                    .padding(.top, Spacing.md)
                    .padding(.bottom, Spacing.xl)
                }
            }
        }
        .navigationBarHidden(true)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("CURRENT FOCUS")
                .font(.system(size: 12, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.primary)
            Text(liveGoal.title).styleH1()
            Text("Target date: \(liveGoal.dueDate.longMonthDayYear)")
                .font(AppFont.bodyLg())
                .foregroundStyle(Theme.onSurfaceVariant)
        }
    }

    private var progressCard: some View {
        Card {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack {
                    Text("Overall Progress").styleH3()
                    Spacer()
                    Text("\(Int(liveGoal.progress * 100))%")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(Theme.primary)
                }
                AppProgressBar(value: liveGoal.progress)
                if let amount = liveGoal.amountDescription {
                    HStack {
                        let parts = amount.components(separatedBy: "·")
                        Text(parts.first?.trimmingCharacters(in: .whitespaces) ?? "")
                            .font(.system(size: 13))
                            .foregroundStyle(Theme.onSurfaceVariant)
                        Spacer()
                        if parts.count > 1 {
                            Text(parts[1].trimmingCharacters(in: .whitespaces))
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.onSurfaceVariant)
                        }
                    }
                    .padding(.top, 4)
                }
            }
        }
    }

    private var milestonesSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("MILESTONES")
                .font(.system(size: 12, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.onSurfaceVariant)

            Card(padding: 0) {
                VStack(spacing: 0) {
                    ForEach(Array(liveGoal.milestones.enumerated()), id: \.element.id) { idx, milestone in
                        milestoneRow(milestone)
                        if idx < liveGoal.milestones.count - 1 {
                            Divider()
                                .overlay(Theme.outlineVariant.opacity(0.5))
                                .padding(.leading, 56)
                        }
                    }
                }
            }
        }
    }

    private func milestoneRow(_ milestone: Milestone) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            CircleCheckbox(isChecked: milestone.isCompleted) {
                store.toggleMilestone(in: liveGoal, milestone: milestone)
            }
            .padding(.top, 2)
            VStack(alignment: .leading, spacing: 6) {
                Text(milestone.title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(milestone.isCompleted ? Theme.onSurfaceVariant : Theme.onSurface)
                    .strikethrough(milestone.isCompleted, color: Theme.onSurfaceVariant)

                if milestone.isCompleted, let date = milestone.completedDate {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 12))
                        Text("Completed \(date)")
                            .font(.system(size: 12, weight: .medium))
                    }
                    .foregroundStyle(Theme.success)
                } else if let cur = milestone.progressCurrent, let total = milestone.progressTotal {
                    HStack(spacing: Spacing.sm) {
                        AppProgressBar(value: Double(cur) / Double(total),
                                       height: 6)
                            .frame(width: 110)
                        TagLabel(text: "\(cur)/\(total) days",
                                 color: Theme.primaryFixed,
                                 textColor: Theme.primary)
                    }
                }
            }
            Spacer()
        }
        .padding(Spacing.md)
    }

    private var weeklyPlanSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("THIS WEEK'S PLAN")
                .font(.system(size: 12, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.onSurfaceVariant)
            VStack(spacing: Spacing.sm) {
                ForEach(liveGoal.weeklyPlan) { item in
                    HStack(alignment: .top, spacing: Spacing.md) {
                        Image(systemName: item.sfSymbol)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(Theme.primary)
                            .frame(width: 24)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.title)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(Theme.onSurface)
                            Text(item.detail)
                                .font(.system(size: 13))
                                .foregroundStyle(Theme.onSurfaceVariant)
                        }
                        Spacer()
                    }
                    .padding(Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.surfaceContainerLow)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        GoalDetailView(goal: SampleData.goals[0])
    }
    .environmentObject(GoalStore())
}
