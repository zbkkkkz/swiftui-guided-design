---
name: swiftui-guided-design
description: Approval-gated design workflow for SwiftUI apps. Turns a product need into numbered visual and interaction proposals, implements only the items a person approves, keeps finished screens from drifting, and accepts work only on real simulator renders and recordings. Use when designing, restyling, refining or reviewing SwiftUI screens, components or motion on iOS. Not for backend work, web UIs or refactors that do not change what people see.
license: MIT
---

# SwiftUI Guided Design

The person owns the design decisions. You turn their needs into concrete proposals, build exactly what they approve, and prove the result with renders. A finished screen stays finished until they say otherwise.

## Pick the mode first

| Mode | When | You may edit app UI code? |
|---|---|---|
| **Propose** | Any change to how something looks or moves, unless specific items are already approved | No. Sketch files and scratch previews only |
| **Build** | The person has approved specific item IDs | Only for those IDs |
| **Review** | They ask for a critique, audit or opinion | No. Report findings |
| **Restore** | Undo a change back to the approved state | Yes, always allowed |

A brief that describes goals ("make Home feel premium", "clean up these three pages") is a request for a proposal, not an approval. So is a request to build or create a new screen: what it must contain is the person's requirement, how it looks is still their decision. Propose first, even if the request says "build", "implement" or gives a build command.

Approval is the person naming items after seeing them: "go with 2 and 4", "A, but keep the old header". Two cases count as approval without a proposal round:

- They name one exact, local change ("make this button 60 pt and orange"). Build it, but check the Frozen list and shared components first (step 5).
- They explicitly waive the round ("no proposal, just build it"). List what you will change, one line per item, then build. The waiver ends with the task.

## 1. Read before touching anything

1. Find the project's design memory: `DESIGN.md`, `DECISIONS.md`, `INTERACTIONS.md` or equivalents. If none exist, propose creating them from [templates](templates/) as part of your first proposal.
2. Read the **Frozen** list in `DECISIONS.md`: approved screens and components whose rendering must not change.
3. Read the code of the screens in scope and every shared component they use. Note which other screens use those components.
4. Capture the current render of each screen in scope on the reference device before proposing. See [verification](references/verification.md).

## 2. Turn the need into a proposal

Write it with [the proposal format](references/proposal-format.md). In short:

- Name the task the screen serves, its one primary action and the content that should dominate.
- Inventory only functions that exist or were requested. Never invent a stat, badge, chart, streak or shortcut to fill space.
- Number every change: ID, scope, current → proposed, concrete values (points, radius, token, font, duration, curve), the reason in terms of the task, and what else it touches.
- Show it. Render a sketch board (current next to options A/B/C) as an image, not only prose. Use one option for a local fix and two to four for an open question. Light appearance first unless appearance is the question.
- Review your own sketch against the rules in [SwiftUI craft](references/swiftui-craft.md) and [motion](references/motion.md) before sending it. Re-render after fixes.
- End by listing the IDs and asking which to build. Then stop.

## 3. Keep the approval ledger

- Record each approved item in `DECISIONS.md` with the date and the person's own words. Record rejected directions with the reason, so nobody retries them.
- Partial approval means only those items. The others stay proposals.
- When the person comments on a round, change only what they pointed at. Everything else in that round stays identical.
- Approval for one place is not approval everywhere. Do not reuse one screen's signature control or layout on another screen without asking.
- Approved screens join the Frozen list. See [approval and freeze](references/approval-and-freeze.md).

## 4. Build only what was approved

- Every hunk of the diff maps to an approved ID. If an approved item needs an unapproved change (a shared component that also renders on a frozen screen, a new dependency, a copy change), stop and ask with a one-line proposal.
- Follow [SwiftUI craft](references/swiftui-craft.md) for tokens, shape, type, layout, content and accessibility, and [motion](references/motion.md) for interaction timing.
- Keep data flow, navigation, state and accessibility behaviour intact. Visual work does not change product behaviour.
- Update `DESIGN.md` with the parameters you actually shipped, with links to the source files.

## 5. Protect what is finished

Before editing code that a frozen screen also runs:

1. Capture baseline screenshots of those frozen screens from the unmodified build, on the same simulator, appearance, Dynamic Type size, data and state.
2. Build the change, capture again, and compare pixel by pixel with [`scripts/pixeldiff.swift`](scripts/pixeldiff.swift).
3. Any difference outside regions that change by themselves is a regression. Fix it or ask. Find self-changing regions (animations, live meters, system glass) by comparing the old build with itself first.

## 6. Accept on evidence

Report what each claim rests on, from weakest to strongest: read the code → it builds → simulator render → continuous recording (for anything that moves) → physical device → the person approved it. Reading code or a green build is never visual acceptance.

Check on the reference phone in portrait first, then the smallest supported phone, the largest Dynamic Type size you support, Dark appearance if supported, and Reduce Motion. Details are in [verification](references/verification.md).

## Self-check before you present

- [ ] I was in the right mode, and the diff contains only approved IDs.
- [ ] Frozen screens are pixel-identical, or I listed every difference.
- [ ] The primary action is obvious within three seconds; there is one per region.
- [ ] No invented functions, no filler text, no decoration without a job.
- [ ] Tokens and radii come from the system; inner radius = outer radius − inset.
- [ ] Every state still has its functions: loading, empty, error, disabled, in progress.
- [ ] Selection is not shown by colour alone; targets are at least 44 × 44 pt; Dynamic Type does not clip the primary action.
- [ ] Motion updates state immediately, can be interrupted, and has a Reduce Motion path.
- [ ] I attached the actual renders (and a recording for motion), named the device and settings, and said what is still unverified.

## Never

- Implement a whole brief because it "described the goals".
- Edit a frozen screen, or a shared component it uses, without a baseline and a diff.
- Fill empty space with components, counters or explanatory paragraphs. Secondary features belong on secondary screens.
- Shorten an animation or add a spinner to hide a slow operation. Fix the wait or show honest progress.
- Touch items the person did not mention when they reply to a round.
- Claim a design is accepted because it compiles.
