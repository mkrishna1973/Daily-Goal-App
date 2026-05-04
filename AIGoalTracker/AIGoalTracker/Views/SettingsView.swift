//
//  SettingsView.swift
//  AIGoalTracker
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: GoalStore

    var body: some View {
        ZStack(alignment: .top) {
            Theme.background.ignoresSafeArea()
            VStack(spacing: 0) {
                AppHeader(name: store.userName)
                ScrollView {
                    VStack(alignment: .leading, spacing: Spacing.lg) {
                        header
                        profileCard
                        preferencesSection
                        accountSection
                        statusRow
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
            Text("Settings").styleH1()
            Text("Manage your account and app preferences")
                .font(AppFont.bodyLg())
                .foregroundStyle(Theme.onSurfaceVariant)
        }
    }

    private var profileCard: some View {
        Card {
            HStack(spacing: Spacing.md) {
                ZStack {
                    Circle().fill(Theme.surfaceContainer).frame(width: 56, height: 56)
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(Theme.outlineVariant)
                        .frame(width: 56, height: 56)
                        .clipShape(Circle())
                    Image(systemName: "pencil.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(Theme.primary)
                        .background(Color.white.clipShape(Circle()))
                        .offset(x: 18, y: 18)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.userFullName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Theme.onSurface)
                    Text(store.userEmail)
                        .font(.system(size: 13))
                        .foregroundStyle(Theme.onSurfaceVariant)
                }
                Spacer()
                Text("PRO")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(Theme.primary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Theme.primaryFixed)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.md))
            }
        }
    }

    private var preferencesSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Preferences").styleH2()
            Card(padding: 0) {
                VStack(spacing: 0) {
                    settingsRow(
                        icon: "alarm",
                        iconBG: Theme.primaryFixed,
                        title: "Daily Reminder",
                        subtitle: "Get notified of your daily goals at 8:00 AM",
                        isOn: $store.dailyReminderEnabled
                    )
                    Divider().overlay(Theme.outlineVariant.opacity(0.5)).padding(.leading, 64)
                    settingsRow(
                        icon: "lightbulb",
                        iconBG: Theme.primaryFixed,
                        title: "Smart Nudges",
                        subtitle: "AI-powered suggestions based on your progress",
                        isOn: $store.smartNudgesEnabled
                    )
                }
            }
        }
    }

    private func settingsRow(icon: String, iconBG: Color, title: String,
                             subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: Spacing.md) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconBG)
                    .frame(width: 36, height: 36)
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.primary)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.onSurface)
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.onSurfaceVariant)
            }
            Spacer()
            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(Theme.primary)
        }
        .padding(Spacing.md)
    }

    private var accountSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("Account Settings").styleH2()
            Card(padding: 0) {
                VStack(spacing: 0) {
                    accountRow(icon: "lock.fill", title: "Privacy & Security",
                               color: Theme.onSurface)
                    Divider().overlay(Theme.outlineVariant.opacity(0.5)).padding(.leading, 56)
                    accountRow(icon: "paintpalette.fill", title: "Appearance",
                               color: Theme.onSurface)
                    Divider().overlay(Theme.outlineVariant.opacity(0.5)).padding(.leading, 56)
                    accountRow(icon: "rectangle.portrait.and.arrow.right",
                               title: "Log Out",
                               color: Theme.error,
                               showChevron: false)
                }
            }
        }
    }

    private func accountRow(icon: String, title: String, color: Color, showChevron: Bool = true) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(color)
                .frame(width: 28)
            Text(title)
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(color)
            Spacer()
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Theme.onSurfaceVariant)
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }

    private var statusRow: some View {
        HStack(spacing: Spacing.gutter) {
            statusTile(label: "MEMBERSHIP", value: "Diamond Tier",
                       icon: "rosette",
                       background: Theme.primary,
                       fg: .white,
                       valueColor: .white)
            statusTile(label: "STATUS", value: "Verified",
                       icon: "checkmark.shield.fill",
                       background: Theme.successContainer,
                       fg: Theme.success,
                       valueColor: Theme.success)
        }
    }

    private func statusTile(label: String, value: String, icon: String,
                            background: Color, fg: Color, valueColor: Color) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.18))
                    .frame(width: 32, height: 32)
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(fg)
            }
            Spacer().frame(height: 6)
            Text(label)
                .font(.system(size: 11, weight: .bold))
                .tracking(0.6)
                .foregroundStyle(fg.opacity(0.8))
            Text(value)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(valueColor)
        }
        .padding(Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 130)
        .background(background)
        .clipShape(RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
        .cardShadow()
    }
}

#Preview {
    NavigationStack { SettingsView() }
        .environmentObject(GoalStore())
}
