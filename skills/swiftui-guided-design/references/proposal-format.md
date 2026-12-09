# Proposal format

A proposal is the only artefact of Propose mode. It must let the person approve or reject each change on its own, by ID, without reading code.

## Structure

```markdown
# <Screen or flow> · proposal <round>

**Task.** What the person on this screen is trying to do, in one sentence.
**Primary action.** The one thing this screen asks them to do next.
**Dominant content.** What should be seen first.
**In scope.** Screens and components this proposal may touch.
**Frozen and untouched.** Screens and components that must render identically afterwards.

**Current render.** ![current](sketches/<screen>-current.png)
**Options.** ![board](sketches/<screen>-r1-board.png)

| ID | Scope | Current → proposed | Values | Why (task) | Also touches |
|---|---|---|---|---|---|
| H1 | Home header | Gradient banner with two lines of copy → plain title and one state line | Title `.largeTitle.bold()`; state line `.subheadline`, `secondary` token; 16 pt below title | The banner pushes the primary action below the fold | Nothing shared |
| H2 | Log button | Three equal buttons → one primary button, two secondary links | 52 pt high, radius 14 continuous, `accent` fill; links `.body` | One primary action per region | `PrimaryButtonStyle` is also used on Settings (frozen) → new style, old one untouched |

**Open question.** Only if a decision is genuinely the person's and blocks the work.

**Approve which IDs?** H1, H2, …
```

## Rules for good items

- **One decision per ID.** "Restyle the card" is three decisions (surface, radius, type). Split it.
- **Concrete values.** Points, radius, token names, font style, weight, durations, curves. "More breathing room" is not a value; "24 pt between sections instead of 12" is.
- **Name side effects.** If the item edits a shared component, say which other screens render it and whether any is frozen. Prefer a new variant over changing a frozen one.
- **Real functions only.** If a proposal needs data the app does not have, mark it as a product question, not a design item.
- **IDs are stable.** Keep an item's ID across rounds. New items get new IDs; dropped items are listed as dropped.

## Sketch boards

- Render images. The person should approve what they see. Options that work well in a SwiftUI project:
  - A throwaway `#Preview` or a debug-only screen behind a launch argument, captured from the simulator.
  - A static HTML or SVG board rendered to PNG when the idea is still loose.
- Put the current render on the left and options to the right, at the same scale and on the same device frame (the reference phone in portrait).
- Two to four options for an open direction; one option for a local fix. Label them A, B, C on the image.
- Self-review before sending: check alignment, concentric radii, type scale, contrast and the primary action against [SwiftUI craft](swiftui-craft.md). Fix and re-render. Two rounds of self-review are normal.
- Some people want the board alone, without commentary. If they say so, send images with IDs only.

## Rounds

- Round feedback applies only to the items or panels the person mentioned. Re-render only those; keep the rest byte-identical.
- Keep earlier rounds available below the newest one so the person can compare.
- When they pick an option, restate the approved items with their values in one list before you build.
