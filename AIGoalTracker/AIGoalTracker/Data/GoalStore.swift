//
//  GoalStore.swift
//  AIGoalTracker
//

import Foundation
import SwiftUI

@MainActor
final class GoalStore: ObservableObject {
    @Published var userName: String = "Manoj"
    @Published var userFullName: String = "Manoj Kumar"
    @Published var userEmail: String = "manoj.kumar@productivity.app"

    @Published var goals: [Goal] = SampleData.goals
    @Published var todayTasks: [GoalTask] = SampleData.todayTasks
    @Published var aiPlan: [AIPlanWeek] = SampleData.aiPlan

    // Settings toggles
    @Published var dailyReminderEnabled: Bool = true
    @Published var smartNudgesEnabled: Bool = false

    // Today's focus goal (first one for now)
    var primaryGoal: Goal? { goals.first }

    func toggleTask(_ task: GoalTask) {
        if let idx = todayTasks.firstIndex(where: { $0.id == task.id }) {
            todayTasks[idx].isCompleted.toggle()
        }
    }

    func toggleMilestone(in goal: Goal, milestone: Milestone) {
        guard let gIdx = goals.firstIndex(where: { $0.id == goal.id }),
              let mIdx = goals[gIdx].milestones.firstIndex(where: { $0.id == milestone.id }) else { return }
        goals[gIdx].milestones[mIdx].isCompleted.toggle()
    }

    var completedTodayCount: Int { todayTasks.filter { $0.isCompleted }.count }
    var totalTodayCount: Int { todayTasks.count }
    var todayPercent: Int {
        guard totalTodayCount > 0 else { return 0 }
        return Int(Double(completedTodayCount) / Double(totalTodayCount) * 100)
    }
}
