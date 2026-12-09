# Demo project

A tiny iOS 17+ SwiftUI app that hosts the screens used in [the examples](../examples). It has no dependencies, network or data storage.

```bash
open GuidedDesignDemo.xcodeproj      # or build from the command line:
xcodebuild -project GuidedDesignDemo.xcodeproj -scheme GuidedDesignDemo \
  -destination 'platform=iOS Simulator,name=iPhone 17' build CODE_SIGNING_ALLOWED=NO
```

Every screen has an id. Launch with `-screen <id>` to open it directly (this is how the example renders were captured):

```bash
xcrun simctl launch --terminate-running-process booted dev.example.GuidedDesignDemo -screen garden-home
```

Without the argument, the app shows a list of all screens. `DECISIONS.md` is the demo's design ledger; it marks Garden home as frozen for [example 03](../examples/03-frozen-screen).
