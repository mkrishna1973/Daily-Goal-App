# AI Goal Tracker — iOS (SwiftUI)

A pixel-faithful SwiftUI implementation of the seven AI Goal Tracker screens.

## Open in Xcode

1. Unzip `AIGoalTracker.zip`.
2. Double-click `AIGoalTracker.xcodeproj`.
3. Select an iPhone simulator (iPhone 15 / 16, iOS 17+) and press ⌘R.

> Requires Xcode 15+ and iOS 17 deployment target. To target a different bundle id, change `PRODUCT_BUNDLE_IDENTIFIER` in the target's build settings.

## Project layout

```
AIGoalTracker/
├── AIGoalTracker.xcodeproj/         ← Xcode project file
└── AIGoalTracker/
    ├── AIGoalTrackerApp.swift       ← @main app entry
    ├── RootTabView.swift            ← Bottom tab bar (Home / Goals / Progress / Settings)
    ├── Info.plist
    ├── Assets.xcassets/
    ├── Preview Content/
    ├── Theme/
    │   ├── Theme.swift              ← Colors, spacing, radii, shadows (DESIGN.md tokens)
    │   └── Typography.swift         ← Inter-style type scale (h1, h2, body, label-caps)
    ├── Models/
    │   └── Models.swift             ← Goal, GoalTask, Milestone, AIPlanWeek, etc.
    ├── Data/
    │   ├── GoalStore.swift          ← @MainActor ObservableObject (state)
    │   └── SampleData.swift         ← Seed data matching the screenshots
    ├── Components/
    │   └── Components.swift         ← Card, AppHeader, AppProgressBar, CategoryChip,
    │                                  PrimaryButton, SecondaryButton, CircleCheckbox,
    │                                  TagLabel, GoalCard
    └── Views/
        ├── HomeTodayView.swift          ← "Good Morning" + Today's Focus
        ├── GoalsListView.swift          ← My Goals + Create CTA
        ├── GoalDetailView.swift         ← Milestones + This Week's Plan
        ├── AIPlanPreviewView.swift      ← Multi-week AI plan preview
        ├── CreateGoalView.swift         ← Form: name / timeline / experience / slider
        ├── ProgressDashboardView.swift  ← Stats, weekly chart, AI insight, categories
        └── SettingsView.swift           ← Profile, preferences, account, status tiles
```

## What's implemented

- All 7 screens from the Stitch designs
- Tab bar navigation across Home / Goals / Progress / Settings
- Tap-to-toggle task and milestone checkboxes (state persists in `GoalStore`)
- Working slider, segmented picker, dropdown, and toggles on inputs/settings
- Light shadows, 16-pt cards, pill progress bars, and category chips per the spec
- Custom hex `Color(hex:)` initializer so the DESIGN.md palette ports exactly
- SwiftUI `#Preview` blocks on every view so canvas previews work out of the box

## Notes / Next steps

- Designs use Inter; the app falls back to system (SF Pro) which is visually close.  
  To use Inter, drag the Inter `.ttf` files into the project, list them in `Info.plist` under `UIAppFonts`, and replace the font factory in `Typography.swift` with `Font.custom("Inter-...", size:)`.
- Sample data is in `SampleData.swift` — swap it with your network/Core Data layer when ready.
- The "Regenerate Plan" button on the home screen pushes `AIPlanPreviewView` so you can see the navigation flow.
