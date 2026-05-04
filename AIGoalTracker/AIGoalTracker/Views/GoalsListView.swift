//
//  GoalsListView.swift
//  AIGoalTracker
//

import SwiftUI

struct GoalsListView: View {
    @EnvironmentObject var store: GoalStore
    @State private var showingCreate = false

    // Skip first goal because it's the "primary focus" already shown on Home;
    // for the Goals tab we mirror the screenshot which lists 4 active goals.
    private var listGoals: [Goal] {
        Array(store.goals.dropFirst())
    }

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("My Goals").styleH1()
                            Text("You have \(listGoals.count) active goals for this month. Stay focused.")
                                .font(AppFont.bodyLg())
                                .foregroundStyle(Theme.onSurfaceVariant)
                        }
                        VStack(spacing: Spacing.gutter) {
                            ForEach(listGoals) { goal in
                                NavigationLink {
                                    GoalDetailView(goal: store.goals.first ?? goal)
                                } label: {
                                    GoalCard(goal: goal)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        ctaCard
                    }
                    .padding(.horizontal, Spacing.containerMargin)
                    .padding(.top, Spacing.md)
                    .padding(.bottom, Spacing.xl)
                }
            }
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showingCreate) {
            NavigationStack { CreateGoalView() }
        }
    }

    private var ctaCard: some View {
        VStack(spacing: Spacing.sm) {
            Text("Start something new?")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(.white)
            Text("Define your next milestone and track your journey to success.")
                .font(.system(size: 14))
                .foregroundStyle(.white.opacity(0.85))
                .multilineTextAlignment(.center)
                .padding(.horizontal, Spacing.md)
            Button {
                showingCreate = true
            } label: {
                Text("Create New Goal")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
            }
            .padding(.top, Spacing.sm)
        }
        .padding(Spacing.lg)
        .frame(maxWidth: .infinity)
        .background(
            ZStack {
                Theme.primary
                // Subtle radial accent like the screenshot
                Circle().fill(Color.white.opacity(0.08))
                    .frame(width: 200, height: 200)
                    .offset(x: 110, y: 60)
                Circle().fill(Color.white.opacity(0.06))
                    .frame(width: 160, height: 160)
                    .offset(x: -110, y: -40)
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
        .cardShadow()
    }
}

#Preview {
    NavigationStack {
        GoalsListView()
    }
    .environmentObject(GoalStore())
}
