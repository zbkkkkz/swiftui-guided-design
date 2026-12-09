# Design

The parameters this app actually ships, per object, with links to the code. Update it in the same change as the code.

**Approved direction.** Reading home R1, option C "Typographic" (2026-12-09): no cards. Today's goal is the dominant element, set as a large rounded number with a bar. Then the current book and the streak follow in sections divided by dividers. One pinned primary button: Log reading session.

## Tokens

Private to [`ReadingHome.swift`](../GuidedDesignDemo/ReadingHome.swift) (`Palette`), H3.

| Token | Light | Dark | Used for |
|---|---|---|---|
| `surface` | #F7F5F0 | #161513 | Screen and button-bar background |
| `raised` | #FFFFFF | #22211E | Reserved (no raised surface on Reading home) |
| `ink` | #1C1B18 | #F2EFE8 | Primary text |
| `secondaryInk` | #6B675F | #A39E94 | Labels, metadata, "of 30 min" |
| `accent` | #B4532A | #E0784B | Log button fill, bar fill, streak and goal-met icons |
| `onAccent` | #FFFFFF | #1C1B18 | Text and icon on `accent` |
| `track` | `ink` 10 % | `ink` 10 % | Unfilled part of a progress bar |

Type: system text styles; New York (`.serif`) for the book title only (H4); SF Rounded bold for the goal number. Spacing used: 4, 8, 12, 20, 24. Radius: 14 continuous (button).

## Objects

| Object | Values and composition (source: [`ReadingHome.swift`](../GuidedDesignDemo/ReadingHome.swift)) | Check when designing |
|---|---|---|
| Screen | `ScrollView`, 20 pt side margins, 8 pt top; "Today" `.largeTitle.bold()`; sections separated by `Divider` with 24 pt above and below | Goal stays first |
| Goal section (H1 C, H6, H8) | Number: SF Rounded bold, `@ScaledMetric(relativeTo: .largeTitle)` 72 pt, monospaced digits, `ink`; "of 30 min": `.title3`, `secondaryInk`, 6 pt after the number on its baseline. At large text sizes `ViewThatFits` moves it under the number. Bar 8 pt, 8 pt below. Status line `.subheadline` `secondaryInk`, 8 pt below: "N minutes to go" (inflected) or `checkmark.circle.fill` (`accent`) + "Goal met". One VoiceOver element: "Today's goal", value "18 of 30 minutes. 12 minutes to go" | Goal met is not shown by colour alone |
| Book section (H4) | "Currently reading" `.footnote.semibold` `secondaryInk`; title `.title3` serif semibold `ink`, wraps; author `.subheadline` `secondaryInk`; bar 4 pt, 12 pt above; "Page 142 of 320" `.footnote` monospaced digits. Combined VoiceOver element | No cover art (product decision) |
| Streak (H5) | `flame.fill` in `accent` + "6-day streak" `ink`, `.subheadline.semibold`, monospaced digits, own row after the book | Label, not badge |
| Progress bar | `Capsule`, `track` with an `accent` fill clamped to 0–1; hidden from VoiceOver because the text next to it carries the value | — |
| Log button (H2, H7) | `safeAreaInset(edge: .bottom)`; 20 pt side, 12 pt top, 8 pt bottom; `surface` background. `LogButtonStyle`: min height 52 pt, full width, radius 14 continuous, `accent` fill, `onAccent` `.headline`, `plus` icon. Press scale 0.97: `.easeOut(0.055 s)` in, `.spring(duration: 0.3, bounce: 0.2)` out, scoped with `value: isPressed`. Reduce Motion: opacity 0.85, no scale. Action is empty (product decision) | Label wraps at AX sizes, never truncates |

## References

None.
