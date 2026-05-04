//
//  HomeTodayView.swift
//  AIGoalTracker
//

import SwiftUI

struct HomeTodayView: View {
    @EnvironmentObject var store: GoalStore

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        greeting
                        if let goal = store.primaryGoal {
                            primaryGoalCard(goal)
                        }
                        actionRow
                        todaysFocusSection
                        consistencyCallout
                    }
                    .padding(.horizontal, Spacing.containerMargin)
                    .padding(.top, Spacing.md)
                    .padding(.bottom, Spacing.xl)
                }
            }
        }
        .navigationBarHidden(true)
    }

    private var greeting: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 6) {
                Text("Good Morning, \(store.userName)").styleH1()
                Text("👋").font(.system(size: 28))
            }
            Text("You're \(Int((store.primaryGoal?.progress ?? 0) * 100))% on track")
                .font(AppFont.bodyLg())
                .foregroundStyle(Theme.onSurfaceVariant)
        }
    }

    private func primaryGoalCard(_ goal: Goal) -> some View {
        Card {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(goal.title).styleH3()
                        Text(goal.category.rawValue.uppercased())
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(Theme.onSurfaceVariant)
                            .tracking(0.6)
                    }
                    Spacer()
                    Text("\(Int(goal.progress * 100))%")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(Theme.primary)
                }
                AppProgressBar(value: goal.progress)
                HStack(spacing: 6) {
                    Image(systemName: "clock")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Theme.onSurfaceVariant)
                    Text("\(goal.daysRemaining) days remaining")
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.onSurfaceVariant)
                }
                .padding(.top, 2)
            }
        }
    }

    private var actionRow: some View {
        HStack(spacing: Spacing.gutter) {
            // Add Task tile (light)
            Button {
                // add task
            } label: {
                VStack(spacing: Spacing.sm) {
                    ZStack {
                        Circle().fill(Theme.primaryFixed).frame(width: 44, height: 44)
                        Image(systemName: "plus")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(Theme.primary)
                    }
                    Text("Add Task")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(Theme.onSurface)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Theme.surfaceContainerLowest)
                .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
                .cardShadow()
            }
            .buttonStyle(.plain)

            // Regenerate Plan (filled)
            NavigationLink {
                AIPlanPreviewView()
            } label: {
                VStack(spacing: Spacing.sm) {
                    ZStack {
                        Circle().fill(Color.white.opacity(0.18)).frame(width: 44, height: 44)
                        Image(systemName: "sparkles")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(.white)
                    }
                    Text("Regenerate Plan")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(Theme.primary)
                .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
                .cardShadow()
            }
            .buttonStyle(.plain)
        }
    }

    private var todaysFocusSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text("Today's Focus").styleH2()
                Spacer()
                TagLabel(text: "\(store.totalTodayCount) TASKS")
            }
            Card(padding: 0) {
                VStack(spacing: 0) {
                    ForEach(Array(store.todayTasks.enumerated()), id: \.element.id) { index, task in
                        TaskRow(task: task) {
                            store.toggleTask(task)
                        }
                        if index < store.todayTasks.count - 1 {
                            Divider()
                                .overlay(Theme.outlineVariant.opacity(0.5))
                                .padding(.leading, 56)
                        }
                    }
                }
            }
        }
    }

    private var consistencyCallout: some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Theme.success)
                .padding(.top, 2)
            Text("Your consistency this week is 12% higher than last week. Keep it up to reach your goal by next Friday!")
                .font(AppFont.bodySm())
                .foregroundStyle(Theme.success)
        }
        .padding(Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.successContainer.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
    }
}

// MARK: - Task Row
struct TaskRow: View {
    var task: GoalTask
    var onToggle: () -> Void

    var body: some View {
        HStack(spacing: Spacing.md) {
            CircleCheckbox(isChecked: task.isCompleted, action: onToggle)
            VStack(alignment: .leading, spacing: 2) {
                Text(task.title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(task.isCompleted ? Theme.onSurfaceVariant : Theme.onSurface)
                    .strikethrough(task.isCompleted, color: Theme.onSurfaceVariant)
                Text(task.isCompleted ? "COMPLETED" : task.category.rawValue.uppercased())
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(Theme.onSurfaceVariant)
                    .tracking(0.6)
            }
            Spacer()
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.md)
        .contentShape(Rectangle())
        .onTapGesture { onToggle() }
    }
}

#Preview {
    NavigationStack {
        HomeTodayView()
    }
    .environmentObject(GoalStore())
}
