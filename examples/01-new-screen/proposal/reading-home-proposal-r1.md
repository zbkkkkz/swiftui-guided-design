# Reading home · proposal R1

**Task.** See how today's reading is going and record a session.
**Primary action.** Log reading session.
**Dominant content.** Today's goal progress (18 of 30 min).
**In scope.** New file `GuidedDesignDemo/ReadingHome.swift` (root view `ReadingHome`, all helpers private) and one entry in `GuidedDesignDemo/Showcase.swift` (id `home`, title "Reading home"). Neither exists yet; nothing is built until IDs are approved.
**Frozen and untouched.** No Frozen list exists yet (no design memory in the project). `DemoApp.swift` / `ScreenHost` and the `placeholder` entry stay as they are.

**Content (requested only).** Goal 30 min, 18 done · current book "The Left Hand of Darkness", Ursula K. Le Guin, page 142 of 320 · Log reading session button · 6-day streak. The only derived line is "12 minutes to go" (30 − 18). No cover art, history, charts, percentages or extra shortcuts.

**Current render.** There is no reading home yet; the app opens the Showcase list.
![current](sketches/reading-home-current.png)

**Options** (iPhone 18 Pro simulator, iOS 27.2, Light, default text size, sample data):
![board](sketches/reading-home-r1-board.png)

**Largest text size check** (same options at AX5, after one self-review fix):
![ax5](sketches/reading-home-r1-ax5-board.png)

## Items

| ID | Scope | Current → proposed | Values | Why (task) | Also touches |
|---|---|---|---|---|---|
| M1 | Project | No design memory → create `design/DESIGN.md`, `design/DECISIONS.md`, `design/INTERACTIONS.md` from the skill templates | Ledger records your words for each approved ID; Reading home joins the Frozen list once you approve the built render | Keeps approved work from drifting later | Docs only |
| H1 | Layout direction | Nothing → pick **one** of A / B / C | **A · Goal ring:** ring 220 pt, 18 pt stroke, round caps, starts at 12 o'clock; "18" rounded bold 56 pt (scaled), "of 30 min" `.subheadline`; "12 minutes to go" `.body` 16 pt below; book in one raised card (radius 20, 16 pt padding) 32 pt below. **B · Book first:** book is a hero card (radius 24, 20 pt padding, title `.title` serif bold); goal below as a row "Today's goal · 18 / 30 min" `.headline` + 8 pt bar + "12 minutes to go" `.footnote`. **C · Typographic:** no cards; "18" rounded bold 72 pt (scaled) + "of 30 min" `.title3`, 8 pt bar, then sections split by dividers with 24 pt above and below: book, then streak | A and C let the goal dominate, which matches the task; B makes the book dominant and puts the goal below the fold at the largest text size | Nothing shared |
| H2 | Log button | — → one full-width primary button pinned above the home indicator (`safeAreaInset(edge: .bottom)`) | 52 pt min height, radius 14 continuous, `accent` fill, white `.headline`, `plus` icon + "Log reading session"; 20 pt side margins, 12 pt above, 8 pt below; bar background = `surface`; wraps to two lines at AX sizes, never truncates | One primary action, always reachable without scrolling | Nothing shared |
| H3 | Colour tokens | System defaults → private tokens in `ReadingHome.swift` | Light: `surface` #F7F5F0, `raised` #FFFFFF, `ink` #1C1B18, `secondaryInk` #6B675F, `accent` #B4532A, `track` = ink 10 %. Dark (proposed, not rendered): `surface` #161513, `raised` #22211E, `ink` #F2EFE8, `secondaryInk` #A39E94, `accent` #E0784B with `ink`-dark #1C1B18 button text | Warm paper tone fits reading; secondary text ≈ 5.2:1 and button text ≈ 5:1 on Light (estimated) | Nothing shared |
| H4 | Book title face | — → New York (`.serif` design) for the book title only; everything else SF | `.title3` semibold (A, C) or `.title` bold (B); title wraps, never truncates | Separates "the book" from app chrome without decoration | Nothing shared |
| H5 | Streak | — → text label with icon, not a badge or counter tile | `flame.fill` in `accent` + "6-day streak" `ink`, `.subheadline` semibold, monospaced digits. Placement follows H1: trailing in the header (A, B) or its own row at the end (C) | Requested, but secondary to today's goal; the label carries meaning, not the colour | Nothing shared |
| H6 | Goal states | — → in-progress and goal-met | In progress: "N minutes to go". Goal met (done ≥ goal): ring/bar full, line becomes `checkmark.circle.fill` + "Goal met" (icon + words, not colour alone). Not rendered in this round | Every state keeps its meaning | Nothing shared |
| H7 | Button press motion | — → pressed state | Scale 0.97: press `.easeOut(0.055 s)`, release `.spring(duration: 0.3, bounce: 0.2)`, scoped with `animation(_:value: isPressed)`. Reduce Motion: no scale, opacity 0.85 while pressed | Immediate tap feedback; no queued animation | Nothing shared |
| H8 | Large text | — → accessibility-size behaviour (already applied in the AX5 board) | At accessibility sizes the header stacks the streak under "Today" (`AnyLayout` V/H, one view tree); ring diameter `@ScaledMetric` 220 pt capped at 320 pt; big numbers `@ScaledMetric`; ring centre text `lineLimit(1)`, `minimumScaleFactor(0.5)`; content scrolls under the pinned button | First AX5 render clipped the streak ("strea/k") and overflowed the ring; fixed in the sketches | Nothing shared |

## Product questions (not design items)

1. **What does "Log reading session" do?** No log flow is defined (timer, manual minutes and pages, or both). Unless you say otherwise, the build wires the button to an empty action with the sample data unchanged.
2. **No book in progress.** The empty state would need a function such as "Choose a book" that was not requested. Until decided, the build only handles the requested sample book.
3. **Cover art.** The data has no cover images, so no option shows a cover. Tell me if covers exist.

## Self-review notes

- Two review rounds: round 1 found the AX5 clipping fixed by H8; the default-size renders did not change.
- Option C at AX5 wraps "of 30 / min" under the number. If you pick C I would switch that line below the number at accessibility sizes (`ViewThatFits`).
- Option B at AX5: the goal is below the fold, behind the book card.
- Not verified: Dark appearance, smallest supported phone, Reduce Motion, the goal-met state, VoiceOver order. These come with the build.

## Temporary sketch code

`GuidedDesignDemo/SketchReadingHome.swift` (ids `sketch-home-a`, `-b`, `-c`) and the one marked line in `Showcase.swift` exist only to render this board. They are deleted when `ReadingHome` is built.

**Approve which IDs?** M1 · H1 (A, B or C) · H2 · H3 · H4 · H5 · H6 · H7 · H8
