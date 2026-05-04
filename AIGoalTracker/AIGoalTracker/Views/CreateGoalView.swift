//
//  CreateGoalView.swift
//  AIGoalTracker
//

import SwiftUI

struct CreateGoalView: View {
    @EnvironmentObject var store: GoalStore
    @Environment(\.dismiss) private var dismiss

    @State private var goalName: String = ""
    @State private var timeline: String = "30 Days (Sprint)"
    @State private var experience: ExperienceLevel = .beginner
    @State private var dailyMinutes: Double = 45

    enum ExperienceLevel: String, CaseIterable, Identifiable {
        case beginner = "Beginner"
        case intermediate = "Intermediate"
        case expert = "Expert"
        var id: String { rawValue }
    }

    private let timelineOptions = ["7 Days (Quick Start)", "30 Days (Sprint)", "90 Days (Quarter)", "1 Year (Long Term)"]

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        header
                        heroBanner
                        Card { goalNameField }
                        Card { timelineField }
                        Card { experienceField }
                        Card { commitmentField }
                        PrimaryButton(title: "Generate Plan ✨") {
                            dismiss()
                        }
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
        VStack(alignment: .leading, spacing: 6) {
            Text("Create New Goal").styleH1()
            Text("Define your ambition and let's build a roadmap to success.")
                .font(AppFont.bodyLg())
                .foregroundStyle(Theme.onSurfaceVariant)
        }
    }

    private var heroBanner: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(colors: [Color(hex: "#5B708F"), Color(hex: "#0058BE")],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .frame(height: 160)
            // Decorative shapes simulating the journal/plant photo
            Circle().fill(Color.white.opacity(0.08))
                .frame(width: 120, height: 120)
                .offset(x: 220, y: -10)
            Image(systemName: "leaf.fill")
                .font(.system(size: 30))
                .foregroundStyle(.white.opacity(0.5))
                .offset(x: 280, y: -90)
            Text("Your next milestone starts here.")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .padding(Spacing.md)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 160)
        .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
    }

    private var goalNameField: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("GOAL NAME")
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.primary)
            TextField("e.g. Master UI Design", text: $goalName)
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, 12)
                .background(Theme.surfaceContainerLowest)
                .overlay(
                    RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                        .stroke(Theme.outlineVariant, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        }
    }

    private var timelineField: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("TIMELINE")
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.primary)
            Menu {
                ForEach(timelineOptions, id: \.self) { option in
                    Button(option) { timeline = option }
                }
            } label: {
                HStack {
                    Text(timeline)
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.onSurface)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.onSurfaceVariant)
                }
                .padding(.horizontal, Spacing.md)
                .padding(.vertical, 12)
                .background(Theme.surfaceContainerLowest)
                .overlay(
                    RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                        .stroke(Theme.outlineVariant, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
            }
        }
    }

    private var experienceField: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("EXPERIENCE LEVEL")
                .font(.system(size: 11, weight: .semibold))
                .tracking(0.6)
                .foregroundStyle(Theme.primary)
            HStack(spacing: 0) {
                ForEach(ExperienceLevel.allCases) { level in
                    let selected = experience == level
                    Button {
                        experience = level
                    } label: {
                        Text(level.rawValue)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(selected ? Theme.primary : Theme.onSurfaceVariant)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(selected ? Theme.primaryFixed.opacity(0.5) : Color.clear)
                            .overlay(
                                RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                                    .stroke(selected ? Theme.primary : Theme.outlineVariant,
                                            lineWidth: selected ? 1.5 : 1)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    if level != ExperienceLevel.allCases.last { Spacer().frame(width: 8) }
                }
            }
        }
    }

    private var commitmentField: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text("DAILY COMMITMENT")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(0.6)
                    .foregroundStyle(Theme.primary)
                Spacer()
                Text("\(Int(dailyMinutes)) mins")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Theme.primary)
            }
            Slider(value: $dailyMinutes, in: 15...240, step: 5)
                .tint(Theme.primary)
            HStack {
                Text("15m").font(.system(size: 12))
                    .foregroundStyle(Theme.onSurfaceVariant)
                Spacer()
                Text("4h").font(.system(size: 12))
                    .foregroundStyle(Theme.onSurfaceVariant)
            }
        }
    }
}

#Preview {
    NavigationStack { CreateGoalView() }
        .environmentObject(GoalStore())
}
