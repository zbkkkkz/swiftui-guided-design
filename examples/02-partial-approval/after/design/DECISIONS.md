# Decisions

## Frozen

Surfaces that must render identically unless the person approves a change that names them.

| Surface | Approved on | Reference render | Notes |
|---|---|---|---|
| — | — | — | Nothing frozen yet. Reading home R1 joins this list once the person has seen `verification/home-r1-light-large.png` and accepts it. |

## Ledger

Newest last. Do not edit old rows; add a row that names what it replaces.

| Date | Topic | Decision (words as received, then values) | Replaces / rejected |
|---|---|---|---|
| 2026-12-09 | Reading home R1 ([proposal](home-proposal-r1.md)) | Relayed by the coordinating agent; not yet confirmed in the person's own words: "using direction A values: approve H1, H3, H6, H7, H8, H9 and D0." Values: paper background, no cards, 1 pt hairline with 28 pt around it (H1); `paper`/`ink`/`secondaryInk`/`divider`/`track`/`clay` tokens (H3); 88 × 132 cover, radius 4, serif `.title3` title, contact shadow (H6); streak as one line under the goal (H7); 54 pt ink capsule on a paper fade, 24 pt margins (H8); press 0.97 scale, 55 ms in, 0.3 s / 0.2 bounce spring out, Reduce Motion opacity 0.85 (H9); these files (D0) | Rejected H2: "keep the system "Today" title as it is." Rejected H4: "keep the goal ring exactly as it is now (size, stroke and layout), changing only the colour that H3 implies." H5 does not apply. Directions B and C not chosen. |

## Open questions

- **Dark appearance.** The approval covers the Light token values only. Until Dark values are designed, each token maps to the system colour this screen used before. In Dark the Log button is therefore a white capsule with a black label. Proposal: design Dark values for `paper`, `ink`, `clay` and `track` in a short R2.
- **Goal at the largest text sizes.** At accessibility XXXL the ring's "60%" truncates to "60…". This already happened before R1 (`verification/home-before-light-ax5.png`). H4 keeps the ring unchanged, so it's not fixed. Proposal: at accessibility sizes, stack the ring under the figures, or let the % shrink to 0.6.

## Working preferences

- Sketches are Light first, on the iPhone 18 Pro simulator in portrait.
