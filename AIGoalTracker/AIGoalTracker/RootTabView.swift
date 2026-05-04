//
//  RootTabView.swift
//  AIGoalTracker
//

import SwiftUI

struct RootTabView: View {
    @State private var selection: Tab = .home

    enum Tab { case home, goals, progress, settings }

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack {
                HomeTodayView()
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }
            .tag(Tab.home)

            NavigationStack {
                GoalsListView()
            }
            .tabItem {
                Label("Goals", systemImage: "trophy")
            }
            .tag(Tab.goals)

            NavigationStack {
                ProgressDashboardView()
            }
            .tabItem {
                Label("Progress", systemImage: "chart.bar")
            }
            .tag(Tab.progress)

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
            .tag(Tab.settings)
        }
        .tint(Theme.primary)
    }
}

#Preview {
    RootTabView().environmentObject(GoalStore())
}
