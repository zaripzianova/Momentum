# Momentum

A fully redesigned SwiftUI experience for tracking routines. The app keeps the original functionality—habit tracking, creation, and settings management—but introduces a new visual language, typography, and layout to feel like an entirely different product.

## Highlights

- **Momentum Dashboard**: Gradient hero card, metric pills, and rich habit tiles with linear progress plus dot grids.
- **Floating Creation Flow**: “Design Habit” screen with section cards, color palette, icon picker, and adaptive weekday controls.
- **Control Center**: Card-based settings with segmented pickers, action grids, and revamped Face ID panel.
- **Face ID Hub**: Status card, passcode stepper, quick actions, and a dedicated “Danger Zone” for destructive tasks.

## Requirements

- macOS 15.0 (Sequoia) or newer  
- Xcode 16 / Swift 5.10  
- Target: iOS 17+

## Getting Started

```bash
open Momentum.xcodeproj
```

1. Choose the `Momentum` scheme and desired device/simulator.  
2. Build & run with `⌘R`.  
3. Add habits via the floating button to explore the new visuals.

## Key Files

- `MomentumApp.swift` – app entry point  
- `ContentView.swift` – tab scaffolding + Momentum dashboard + Control Center  
- `Habit.swift` – habit model and sample data  
- `HabitRowView.swift` – gradient habit cards and dot grid component  
- `NewHabitView.swift` – “Design Habit” creation flow with reusable section/flow layouts  
- `FaceID.swift` – modernized biometrics settings screen

## Roadmap Ideas

- Persist data with CoreData/SwiftData  
- Expand notification scheduling  
- Ship real import/export + feedback flows  
- Add theming presets and typography controls

## License

Not licensed. Add your preferred license before distributing.

