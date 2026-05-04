//
//  Models.swift
//  AIGoalTracker
//

import Foundation
import SwiftUI

// MARK: - Category
enum GoalCategory: String, CaseIterable, Identifiable, Codable {
    case health = "Health"
    case finance = "Finance"
    case personal = "Personal"
    case skills = "Skills"
    case nutrition = "Nutrition"
    case exercise = "Exercise"
    case mindfulness = "Mindfulness"
    case healthFitness = "Health & Fitness"

    var id: String { rawValue }

    var sfSymbol: String {
        switch self {
        case .health, .healthFitness: return "figure.run"
        case .finance: return "banknote"
        case .personal: return "book.closed"
        case .skills: return "globe"
        case .nutrition: return "leaf"
        case .exercise: return "figure.strengthtraining.traditional"
        case .mindfulness: return "moon.stars"
        }
    }

    var background: Color {
        switch self {
        case .health, .healthFitness: return Theme.Category.healthBG
        case .finance: return Theme.Category.financeBG
        case .personal: return Theme.Category.personalBG
        case .skills: return Theme.Category.skillsBG
        case .nutrition: return Theme.Category.nutritionBG
        case .exercise: return Theme.Category.exerciseBG
        case .mindfulness: return Theme.Category.mindfulnessBG
        }
    }

    var iconTint: Color {
        switch self {
        case .health, .healthFitness, .skills, .exercise: return Theme.primary
        case .finance: return Theme.tertiary
        case .personal: return Theme.success
        case .nutrition: return Color(hex: "#8A6D00")
        case .mindfulness: return Color(hex: "#5B45A6")
        }
    }
}

// MARK: - Task
struct GoalTask: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var category: GoalCategory
    var isCompleted: Bool = false
}

// MARK: - Milestone
struct Milestone: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var isCompleted: Bool = false
    var completedDate: String? = nil
    var progressCurrent: Int? = nil
    var progressTotal: Int? = nil
}

// MARK: - Plan Item (this week's plan)
struct PlanItem: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var detail: String
    var sfSymbol: String
}

// MARK: - Goal
struct Goal: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var category: GoalCategory
    var progress: Double // 0.0 - 1.0
    var dueDate: Date
    var daysRemaining: Int
    var subtitle: String?
    var milestones: [Milestone] = []
    var weeklyPlan: [PlanItem] = []
    var amountDescription: String? = nil // e.g. "6.5 lbs lost  |  3.5 lbs remaining"
}

// MARK: - AI Plan
struct AIPlanWeek: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var weekNumber: Int
    var title: String
    var tasks: [AIPlanTask]
    var weeklyProgress: Double
    var locked: Bool = false
}

struct AIPlanTask: Identifiable, Codable, Hashable {
    var id: UUID = UUID()
    var title: String
    var detail: String
    var isCompleted: Bool
    var locked: Bool = false
}

// MARK: - Progress Insight
struct ProgressStat: Identifiable, Hashable {
    var id: UUID = UUID()
    var label: String
    var value: String
    var subtitle: String?
    var sfSymbol: String?
    var tint: Color
}

struct WeeklyActivity: Identifiable, Hashable {
    var id: UUID = UUID()
    var dayLabel: String
    var primary: Double // 0-1
    var secondary: Double // 0-1
}
