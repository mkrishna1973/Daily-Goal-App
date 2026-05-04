//
//  AIGoalTrackerApp.swift
//  AIGoalTracker
//
//  iOS-inspired AI Goal Tracker app.
//

import SwiftUI

@main
struct AIGoalTrackerApp: App {
    @StateObject private var store = GoalStore()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(store)
                .preferredColorScheme(.light)
        }
    }
}
