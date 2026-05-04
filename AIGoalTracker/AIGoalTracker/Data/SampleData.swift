//
//  SampleData.swift
//  AIGoalTracker
//

import Foundation

enum SampleData {

    static let goals: [Goal] = {
        let cal = Calendar.current
        return [
            Goal(
                title: "Lose 10 lbs",
                category: .healthFitness,
                progress: 0.65,
                dueDate: cal.date(from: DateComponents(year: 2024, month: 9, day: 30))!,
                daysRemaining: 12,
                subtitle: nil,
                milestones: [
                    Milestone(title: "Initial weight assessment & calorie goal",
                              isCompleted: true, completedDate: "Aug 12"),
                    Milestone(title: "Consistent 5k steps daily for 2 weeks",
                              isCompleted: false, progressCurrent: 8, progressTotal: 10),
                    Milestone(title: "Master meal prepping for work days",
                              isCompleted: false)
                ],
                weeklyPlan: [
                    PlanItem(title: "3x Cardio Sessions",
                             detail: "Focus on zone 2 heart rate for 45 mins.",
                             sfSymbol: "figure.run"),
                    PlanItem(title: "High Protein Diet",
                             detail: "Target 120g protein daily to maintain muscle.",
                             sfSymbol: "fork.knife"),
                    PlanItem(title: "7h Sleep Minimum",
                             detail: "Essential for cortisol control and recovery.",
                             sfSymbol: "moon.stars")
                ],
                amountDescription: "6.5 lbs lost  ·  3.5 lbs remaining"
            ),
            Goal(
                title: "Morning Marathon Prep",
                category: .health,
                progress: 0.65,
                dueDate: cal.date(from: DateComponents(year: 2024, month: 10, day: 12))!,
                daysRemaining: 30,
                subtitle: "65% Complete"
            ),
            Goal(
                title: "Savings Growth Fund",
                category: .finance,
                progress: 0.40,
                dueDate: cal.date(from: DateComponents(year: 2024, month: 11, day: 5))!,
                daysRemaining: 54,
                subtitle: "40% Complete"
            ),
            Goal(
                title: "Finish \"Atomic Habits\"",
                category: .personal,
                progress: 0.92,
                dueDate: cal.date(from: DateComponents(year: 2024, month: 10, day: 5))!,
                daysRemaining: 23,
                subtitle: "92% Complete"
            ),
            Goal(
                title: "French B1 Certification",
                category: .skills,
                progress: 0.15,
                dueDate: cal.date(from: DateComponents(year: 2024, month: 12, day: 20))!,
                daysRemaining: 99,
                subtitle: "15% Complete"
            )
        ]
    }()

    static let todayTasks: [GoalTask] = [
        GoalTask(title: "Morning 30-min brisk walk", category: .exercise, isCompleted: true),
        GoalTask(title: "Log high-protein lunch", category: .nutrition, isCompleted: false),
        GoalTask(title: "Evening gym: Upper Body A", category: .exercise, isCompleted: false),
        GoalTask(title: "Meditate for 10 minutes", category: .mindfulness, isCompleted: false)
    ]

    static let aiPlan: [AIPlanWeek] = [
        AIPlanWeek(
            weekNumber: 1,
            title: "Foundation Phase",
            tasks: [
                AIPlanTask(title: "Task 1: Market Analysis",
                           detail: "Deep dive into current sector trends and competitor positioning.",
                           isCompleted: true),
                AIPlanTask(title: "Task 2: Resource Allocation",
                           detail: "Identify key stakeholders and budget requirements for Q3.",
                           isCompleted: false)
            ],
            weeklyProgress: 0.5,
            locked: false
        ),
        AIPlanWeek(
            weekNumber: 2,
            title: "Execution Setup",
            tasks: [
                AIPlanTask(title: "Task 1: Pilot Launch Strategy",
                           detail: "Establish core KPIs for the initial user feedback cycle.",
                           isCompleted: false, locked: true)
            ],
            weeklyProgress: 0.0,
            locked: true
        )
    ]

    static let weeklyActivity: [WeeklyActivity] = [
        WeeklyActivity(dayLabel: "M", primary: 0.5, secondary: 0.6),
        WeeklyActivity(dayLabel: "T", primary: 0.7, secondary: 0.4),
        WeeklyActivity(dayLabel: "W", primary: 0.4, secondary: 0.5),
        WeeklyActivity(dayLabel: "T", primary: 0.95, secondary: 0.7),
        WeeklyActivity(dayLabel: "F", primary: 0.55, secondary: 0.45),
        WeeklyActivity(dayLabel: "S", primary: 0.6, secondary: 0.3),
        WeeklyActivity(dayLabel: "S", primary: 0.25, secondary: 0.35)
    ]
}
