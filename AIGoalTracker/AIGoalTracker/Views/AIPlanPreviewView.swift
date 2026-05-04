//
//  AIPlanPreviewView.swift
//  AIGoalTracker
//

import SwiftUI

struct AIPlanPreviewView: View {
    @EnvironmentObject var store: GoalStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.lg) {
                        header
                        VStack(spacing: Spacing.md) {
                            ForEach(store.aiPlan) { week in
                                weekCard(week)
                            }
                        }
                        actions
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
        VStack(alignment: .leading, spacing: 6) {
            Text("AI Plan Preview").styleH1()
            Text("We've tailored a custom momentum strategy for your upcoming goals.")
                .font(AppFont.bodyLg())
                .foregroundStyle(Theme.onSurfaceVariant)
        }
    }

    private func weekCard(_ week: AIPlanWeek) -> some View {
        Card {
            VStack(alignment: .leading, spacing: Spacing.md) {
                HStack {
                    HStack(spacing: Spacing.sm) {
                        TagLabel(text: "Week \(week.weekNumber)",
                                 color: week.locked ? Theme.surfaceContainerHigh : Theme.primary,
                                 textColor: week.locked ? Theme.onSurfaceVariant : .white)
                        Text(week.title)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(Theme.onSurface)
                    }
                    Spacer()
                    Image(systemName: "sparkles")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Theme.primary)
                }

                VStack(spacing: Spacing.sm) {
                    ForEach(week.tasks) { task in
                        taskCard(task)
                    }
                }

                if week.locked {
                    HStack(alignment: .top, spacing: Spacing.sm) {
                        Image(systemName: "info.circle")
                            .foregroundStyle(Theme.primary)
                        Text("Tasks for Week \(week.weekNumber) will unlock after completing Week \(week.weekNumber - 1) milestones.")
                            .font(AppFont.bodySm())
                            .foregroundStyle(Theme.primary)
                    }
                    .padding(Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Theme.primaryFixed.opacity(0.5))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
                } else {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text("WEEKLY PROGRESS")
                                .font(.system(size: 11, weight: .semibold))
                                .tracking(0.6)
                                .foregroundStyle(Theme.onSurfaceVariant)
                            Spacer()
                            Text("\(Int(week.weeklyProgress * 100))%")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(Theme.primary)
                        }
                        AppProgressBar(value: week.weeklyProgress)
                    }
                    .padding(.top, 4)
                }
            }
        }
    }

    private func taskCard(_ task: AIPlanTask) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            if task.locked {
                Image(systemName: "lock.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.outline)
                    .frame(width: 24, height: 24)
            } else {
                ZStack {
                    Circle()
                        .stroke(task.isCompleted ? Theme.primary : Theme.outlineVariant, lineWidth: 2)
                        .frame(width: 24, height: 24)
                    if task.isCompleted {
                        Circle().fill(Theme.primary).frame(width: 24, height: 24)
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(task.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(task.locked ? Theme.onSurfaceVariant : Theme.onSurface)
                Text(task.detail)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.onSurfaceVariant)
            }
            Spacer()
        }
        .padding(Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(task.locked ? Theme.surfaceContainer.opacity(0.5) : Theme.surfaceContainerLow)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
    }

    private var actions: some View {
        VStack(spacing: Spacing.sm) {
            PrimaryButton(title: "Accept Plan", systemImage: "arrow.right") {
                dismiss()
            }
            SecondaryButton(title: "Edit Plan", systemImage: "pencil") {}
        }
    }
}

#Preview {
    NavigationStack { AIPlanPreviewView() }
        .environmentObject(GoalStore())
}
