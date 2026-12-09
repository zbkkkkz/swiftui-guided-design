# Design

The parameters this app ships, per object, with links to the code. Update this file in the same change as the code.

**Approved direction.** Reading home R1, direction A values (2026-12-09, relayed approval, see [DECISIONS](DECISIONS.md)). The screen is a warm paper page with no cards: sections are grouped by spacing and one hairline, there is one muted clay accent for progress, and an ink capsule is the single primary action. The system "Today" large title and the goal ring geometry are kept as they were.

## Tokens

Defined in the `private extension Color` in [`ReadingHome.swift`](../GuidedDesignDemo/ReadingHome.swift).

| Token | Light | Dark (interim fallback, not designed) | Used for |
|---|---|---|---|
| `paper` | #F5F1E8 | `systemGroupedBackground` | Screen background, button label, fade under the button |
| `ink` | #23211D | `label` | Primary text, Log button fill |
| `secondaryInk` | #6B655B | `secondaryLabel` | Labels, metadata |
| `divider` | #DED8CB | `separator` | Section hairline |
| `track` | #E6E0D3 | old accent at 15 % | Goal ring track |
| `clay` | #A8573A | old accent #D66B3D | Ring and book progress fill, streak flame |

Type: system text styles; New York (`design: .serif`) only for the book title. Spacing: 24 pt screen margins, 28 pt above and below the hairline, 18 pt from goal to streak.

## Objects

| Object | Values and composition (source: [`ReadingHome.swift`](../GuidedDesignDemo/ReadingHome.swift)) | Check when designing |
|---|---|---|
| Goal section | Unchanged geometry: 112 pt ring, 12 pt stroke, HStack spacing 20, rounded `.largeTitle` bold figure. Colours from tokens. `GoalSection`, `ProgressRing` | "60%" truncates at accessibility sizes (open question) |
| Streak line | Outline `flame` in `clay`, "N-day streak" semibold `ink`, sentence in `secondaryInk`, `.subheadline`, wraps. `StreakLine` | Stays one supporting line, not a card |
| Hairline | 1 pt `divider`, hidden from VoiceOver. `Hairline` | The only separator on the page |
| Book section | 88 × 132 cover, radius 4 continuous, contact shadow (1.5 pt at 18 %, y 1 + 8 pt at 8 %, y 4), cover text 11 pt serif semibold; title `.title3` serif semibold `ink`; system `ProgressView` tinted `clay`. `CurrentBookSection`, `BookCover` | The progress track is still the system grey, not `track` |
| Log button | Min height 54 pt, radius 27 (a capsule at one line, which keeps its radius when the label wraps), `ink` fill, `paper` `.headline` label, 24/12 pt inner padding, 24 pt side margins; a paper fade from 0 to 35 % behind it. Press: scale 0.97, `.easeOut` 55 ms in, spring 0.3 s / bounce 0.2 out; Reduce Motion: opacity 0.85. `LogSessionButtonStyle`, `PressableCapsule` | One per screen; the label wraps at the largest sizes |

## References

The skill's SwiftUI craft and motion references, for the radius, shadow and press timings.
