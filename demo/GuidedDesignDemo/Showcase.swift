import SwiftUI

/// Every screen in the demo, by id. Launch with `-screen <id>` to open one directly.
enum Showcase {
    static let entries: [ShowcaseEntry] = [
        // Example 01: the same prompt, built without and with the skill.
        ShowcaseEntry(id: "home-no-skill", title: "Reading home · without the skill") { AnyView(ReadingHomeNoSkill()) },
        ShowcaseEntry(id: "home-guided", title: "Reading home · with the skill (01)") { AnyView(ReadingHomeGuided()) },
        // Example 02: the screen above, refined with partial approval.
        ShowcaseEntry(id: "home-refined", title: "Reading home · refined (02)") { AnyView(ReadingHomeRefined()) },
        // Example 03: Garden home is frozen in DECISIONS.md.
        ShowcaseEntry(id: "garden-home", title: "Garden home (frozen)") { AnyView(GardenHome()) },
        ShowcaseEntry(id: "garden-log", title: "Log watering") { AnyView(LogWatering()) },
    ]
}
