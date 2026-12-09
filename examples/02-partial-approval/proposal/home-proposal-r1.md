# Reading home · proposal R1

**Task.** Someone opens the app to see how today's reading is going and where they are in their book, then logs a session.
**Primary action.** Log reading session (the bottom button, which opens the existing Log session sheet).
**Dominant content.** Today's minutes against the goal, then the current book.
**In scope.** `GuidedDesignDemo/ReadingHome.swift` (showcase id `home`): the screen, its private card, ring, cover, streak and button views. The Log session sheet is out of scope and stays as it is.
**Frozen and untouched.** No Frozen list exists yet (no `DECISIONS.md`). `ReadingHome.swift` shares no views with other screens, so no other screen can change.

**Kept exactly.** All content (goal minutes, goal, minutes to go, goal %, title, author, pages left, page X of Y, book %, cover, streak days and its sentence, Log reading session), the sheet and its Save/Cancel behaviour, state and data flow, accessibility labels and values, the numeric-text transition and the `.smooth` progress animation. Nothing is added.

**Current render.** ![current](sketches/home-current.png)
**Options.** ![board](sketches/home-r1-board.png)
Single panels: [A · Page](sketches/home-r1-a.png) · [B · Book first](sketches/home-r1-b.png) · [C · One sheet](sketches/home-r1-c.png)

Captured on iPhone 18 Pro simulator, iOS 27.2, Light, default text size (`large`), status bar 9:41. The sketches are temporary screens `sketch-home-a/b/c` in `GuidedDesignDemo/SketchReadingHome.swift`.

## The three directions

- **A · Page.** No cards. The screen reads like a page: a serif "Today", a large serif minutes figure with a thin linear meter, the streak as one line under it, a hairline, then the book. An ink-black button. The calmest option, with the biggest departure from the current screen.
- **B · Book first.** The book leads with a large cover and a serif title. Today's goal and the streak follow as two quiet list rows with a small ring. A muted clay button. Best if the book is what people come for.
- **C · One sheet.** The current order and system type stay, but the three cards merge into one warm sheet with inset dividers. The ring is smaller and thinner, and the colour is quieter. The lowest risk and the smallest change.

## Items

Each item can be approved on its own. Where the options differ, the values are given per option.

| ID | Scope | Current → proposed | Values | Why (task) | Also touches |
|---|---|---|---|---|---|
| H1 | Screen surface | Cool grey `systemGroupedBackground` with three white cards (radius 22) → warm paper | **A, B:** `paper` #F5F1E8 background, no cards; sections split by a 1 pt `divider` #DED8CB hairline with 28 pt above and below (B: 32/20 pt, row divider inset 72 pt). **C:** `paper` background with one `raised` #FCFAF5 sheet, radius 20 continuous, 1 pt `divider` border, dividers inset 20 pt from the leading edge | Three identical cards make every block equally loud and read as a template. Spacing and hairlines group the content without boxes | Nothing shared |
| H2 | Title | System large title "Today" (SF Bold) → New York serif | **A, B:** `.largeTitle` serif semibold, drawn in the content with the `.isHeader` trait; 24–28 pt to the first section. **C:** keeps SF. Trade-off: SwiftUI can't set a serif large title in the navigation bar, so the title no longer collapses into the bar on scroll | A book face sets a reading tone at once, at no cost to the content | Navigation-bar behaviour on this screen only |
| H3 | Colour tokens | Two literal oranges (#D66B3D accent, #ED9429 streak) → one muted accent plus warm neutrals | `ink` #23211D, `secondaryInk` #6B655B, `clay` #A8573A (progress fills, flame, B/C button), `track` #E6E0D3. Dark values are proposed with the build; Dark is not sketched | Two saturated oranges compete with each other and with the button. One muted accent keeps the eye on the content | Defines the tokens in one place (new `Color` extension in this file) |
| H4 | Goal figure | 112 pt ring with a 12 pt stroke beside a rounded 34 pt figure | **A:** serif minutes figure (56 pt at default size, scaled with `relativeTo: .largeTitle`), "/ 30 min" in serif `.title3`, % at right, full-width 6 pt `clay` meter on `track`. **B:** 56 pt ring with a 5 pt stroke, % inside, serif `.title` figure beside it. **C:** 84 pt ring with a 6 pt stroke, rounded semibold `.largeTitle` figure | The heavy ring is the loudest object on the screen, but it says what the number already says. A lighter mark keeps the information and drops the weight | Nothing shared |
| H5 | Section order | Goal → book → streak | **B only:** book → goal → streak. **A, C:** unchanged | Only if the book, not the daily count, is what people come back for | Nothing shared |
| H6 | Book block | 72 × 108 cover with radius 6 and a soft 4 pt shadow; `.headline` title | **A:** 88 × 132 cover, radius 4, serif `.title3` semibold title. **B:** 116 × 174 cover, radius 5, serif `.title2` title. **C:** size unchanged, `.headline`. All: soft shadow → contact shadow (1.5 pt blur at 18 % + 8 pt blur at 8 %, y 1/4) so the cover sits on the page | A bigger cover with a book face makes the book feel like the object, not a row of text | Nothing shared |
| H7 | Streak | Full card with a filled flame in a 44 pt orange disc | **A:** one line below "12 minutes to go": outline `flame` in `clay`, "6-day streak" semibold `ink`, then the sentence in `secondaryInk`, all `.subheadline`. **B:** a list row under the goal row, the flame in a 56 pt column aligned with the ring. **C:** the last row of the sheet, min height 56 pt | The streak is supporting context for today's goal, not a peer of the book | Nothing shared |
| H8 | Log button | `.borderedProminent` orange capsule on a `.bar` material strip → solid capsule on a paper fade | 54 pt high capsule, 24 pt side margins, `.headline` label and `plus` icon unchanged. The strip behind it fades from transparent `paper` to `paper` over its top 35 % (no grey bar). **A:** `ink` fill, `paper` label. **B, C:** `clay` fill, white label (contrast about 5.2 : 1) | Still the one primary action, without being the loudest colour on the page. The grey bar breaks the surface | Implemented as a `ButtonStyle`, so the system button behaviour stays |
| H9 | Button press | System prominent-button press → custom pressed state | Scale 0.97: press `.easeOut` 55 ms, release spring 0.3 s, bounce 0.2. Reduce Motion: opacity 0.85, no scale. Not visible in the static board; to be checked with a recording | Custom styling must keep clear touch feedback | Nothing shared |
| D0 | Design memory | None → `design/DESIGN.md`, `design/DECISIONS.md`, `design/INTERACTIONS.md` from the skill templates | Record the approved items, shipped values and the screen's interaction contract | Future rounds need a ledger and a Frozen list | Docs only |

## Notes from self-review

- The sketches take some shortcuts that the build will fix: a fixed 56 pt numeral and fixed book-row heights (A: 132 pt, C: 108 pt). The build uses `relativeTo:` / `@ScaledMetric` and minimum heights so the largest Dynamic Type sizes don't clip.
- In C, the one-line streak row would truncate at large text sizes. If C is chosen, that row wraps to two lines.
- Not checked yet: the largest Dynamic Type size, the smallest supported phone, Dark appearance, Reduce Motion, button press motion. All of these are checked in Build.

## Recommendation

A goes furthest toward "designed and calm". B is the choice if the book should lead. You can also mix them, for example A with H5 from B, or A's surface (H1) with C's ring (H4).

**Approve which direction and IDs?** H1–H9 (per option A, B or C), D0.
