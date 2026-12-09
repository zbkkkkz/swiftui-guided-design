# 02 · Refine an existing screen, approve only part of it

**What it shows:** a vague request ("make it feel designed") becomes a proposal with rendered directions and itemised IDs. The person approves some items and rejects others. The build contains exactly the approved items. The rejected parts stay as they were.

## The request

The starting point is the screen an agent built **without** the skill in [example 01](../01-new-screen): three white cards on grey and a big orange button.

> The Reading home screen works, but it looks like every other AI-generated app: three white cards on grey and a big orange button. Make it feel designed and calm. Keep all the content and behaviour.

## Round 1: proposal, no code

The agent (Claude Opus 5.5, with this skill loaded from `.claude/skills/`) did not touch `ReadingHome.swift`. It rendered the current screen and three directions on the simulator, using temporary sketch screens, and wrote [a proposal](proposal/home-proposal-r1.md) with items H1–H9 and D0, each with concrete values.

![Round 1 board: current, A Page, B Book first, C One sheet](proposal/sketches/home-r1-board.png)

## The approval

> Using direction A values: approve H1, H3, H6, H7, H8, H9 and D0. **Not H2**: keep the system "Today" title as it is. **Not H4**: keep the goal ring exactly as it is now (size, stroke and layout), changing only the colour that H3 implies. H5 does not apply.

## Round 2: build only that

| Existing | Direction A as proposed | Built (A minus H2 and H4) |
|---|---|---|
| ![](existing.png) | ![](proposal/sketches/home-r1-a.png) | ![](after/home-light.png) |

- The title is still the system "Today" (H2 rejected). The ring keeps its original size, stroke and layout; only its colours follow the new tokens (H4 rejected, H3 approved).
- Everything approved is in: warm paper, no cards (H1), one token set (H3), a larger serif book block (H6), the one-line streak (H7), the ink capsule button (H8) and press feedback with a Reduce Motion path (H9).
- One file changed: `ReadingHome.swift` ([diff](after/ReadingHome.diff)). The sketch screens were deleted. The agent created the design records ([DECISIONS](after/design/DECISIONS.md), [DESIGN](after/design/DESIGN.md), [INTERACTIONS](after/design/INTERACTIONS.md)). These files were copied as the agent wrote them, so their relative links point into its working folder.

## What the agent reported without being asked

From its final report, condensed:

- At the largest text size, the wrapped button label ran into the capsule's curved ends. It fixed this without changing the default-size render.
- The ring's "60%" truncates at the largest text size. That was **already the case before** ([existing at AX5](existing-ax5.png) vs [after at AX5](after/home-light-ax5.png)). It was not fixed because H4 kept the ring unchanged; the agent raised it as an open question.
- Dark appearance was never approved, so it falls back to the old system colours. The [Dark render](after/home-dark.png) shows a white button. The agent proposed a short Dark round instead of inventing values.
- It recorded the approval as "relayed, not yet in the person's own words". It put nothing on the Frozen list, because the person had not yet seen the final render.
- Not checked: a recording of the press animation, the smallest phone, a device.

## Verification

Renders: iPhone 18 Pro simulator, iOS 27.2, Light, default text size, status bar 9:41. The final render was re-captured independently from a clean build of the agent's code: `IDENTICAL 1206x2622` against the agent's own capture.
