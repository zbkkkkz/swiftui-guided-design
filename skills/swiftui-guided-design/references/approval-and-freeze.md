# Approval and freeze

Agents tend to "improve" things nobody asked about. This file keeps approved work stable.

## The approval ledger (`DECISIONS.md`)

One row per decision. Keep rejected directions; they stop the next agent from trying them again.

| Date | Topic | Decision (person's words, then the values) | Replaces / rejected |
|---|---|---|---|
| 2026-03-04 | Home header | "Go with H1 and H2." Title `.largeTitle.bold()`, one state line, single primary button | Rejected: gradient banner, three equal buttons |

Rules:

- Write the person's words, not your interpretation. If you are unsure what they approved, ask before building.
- A later decision gets a new row that names the row it replaces. Do not edit history.
- Record scope. "Approved for Home" does not cover Settings.

## The Frozen list

A section at the top of `DECISIONS.md`:

```markdown
## Frozen
| Surface | Approved on | Reference render | Notes |
|---|---|---|---|
| Home (phone portrait) | 2026-03-04 | verification/home-approved.png | Pixel-identical required |
| PrimaryButtonStyle | 2026-03-04 | — | Used by Home and Settings |
```

Rules:

- A frozen surface changes only with explicit approval that names it.
- Adapting to new contexts (bigger windows, a new device class, Dark appearance) must leave the frozen context pixel-identical. Wide-only code paths must not alter the compact path.
- Reverting to the frozen reference is always allowed.

## Pixel identity check

Use it whenever you edit code a frozen surface also runs.

1. Build the **unmodified** source (a git stash, worktree or tarball of the baseline). Install it on simulator A.
2. Build the modified source. Install it on simulator B of the same model and OS.
3. Put both in the same state: same fixture data, appearance, Dynamic Type size, status bar override, screen and scroll position.
4. Capture both and run `swift scripts/pixeldiff.swift baseline.png candidate.png diff.png`.
5. Before blaming your change, compare the baseline with a second capture of itself. Regions that differ there (running animations, live levels, system glass highlights, the clock if not overridden) are excluded, and you must say which.
6. Report the result per surface: identical, or the bounding box and pixel count of each difference.

## Known causes of accidental drift

- A wrapper `.frame(maxWidth:)` or `.frame(maxHeight:)` added for wide windows that centres a child with fractional height. Rounding moves the content by a third of a point at 3×. On compact paths use `alignment: .topLeading`, or keep the wrapper out of the compact view tree.
- Changing a shared style (button, card, font token) to suit one screen. Add a variant instead.
- Replacing `VStack` with `LazyVStack`, or `spacing: nil` with an explicit value, which changes default spacing.
- Moving a modifier before or after `.padding`, `.background` or `.clipShape`.
- Swapping SF Symbol names or rendering modes, which changes optical size.
- Adding `.animation` without a `value:`, which animates unrelated changes.

## When the person says "only adapt, don't touch"

Treat every already-built screen in the current context as frozen for the task. New contexts get new layouts; the old context gets a pixel identity check after each change to shared code.
