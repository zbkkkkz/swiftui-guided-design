# 01 · "Build me a screen"

**What it shows:** the same prompt, with and without the skill. Without it, the agent ships its own design, including product decisions nobody made. With it, the agent proposes rendered options, asks the product questions, and builds only the option the person picks.

## The prompt

Identical in both runs ([prompt.txt](prompt.txt)), condensed:

> Build the home screen for a reading-tracker app. It shows today's reading goal (30 minutes, 18 done), the book currently being read (title, author, page 142 of 320), a button to log a reading session, and the current streak (6 days). Put it in `ReadingHome.swift`… Build check: `xcodebuild …`

Both runs: Claude Opus 5.5 as a Claude Code subagent, each in a fresh copy of the [demo project](../../demo). In the run without the skill, the agent was told not to use any skills. In the run with it, the skill was in the project's `.claude/skills/` folder.

## Without the skill

The agent wrote 347 lines and a finished screen in one go.

<img src="before-no-skill.png" width="300" alt="Three white cards on grey and an orange button" />

It works and it compiles. Along the way it also decided, on its own:

- a **log flow**: a half-height sheet with minutes and end-page steppers that updates the data;
- a **placeholder book cover**, a "178 pages left" line, a 44 % figure and a "Read today to keep it going" line;
- the **visual direction**: grouped grey background, three equal cards, a large orange button.

None of these was wrong to try. But each one is a product or design decision, and nobody was asked.

## With the skill

### Round 1: a proposal, no screen

The agent created no `ReadingHome.swift`. It rendered three directions on the simulator through temporary sketch screens. Then it re-rendered all three at the largest accessibility text size, found two clipping problems and fixed them in the sketches. It wrote [a proposal](proposal/reading-home-proposal-r1.md) with items M1 and H1–H8, each with values.

![Round 1 board](proposal/sketches/reading-home-r1-board.png)

Instead of inventing a log flow, an empty state or covers, it listed them as **product questions**:

> 1. What does "Log reading session" do? No log flow is defined… 2. No book in progress… 3. Cover art. The data has no cover images…

### The approval

> Go with C. Approve M1, H1 = C, H2, H3, H4, H5, H6, H7 and H8. Product questions: the Log button stays an empty action for now, no empty state, no covers.

### Round 2: build

| Approved sketch C | Built | Built, largest text size |
|---|---|---|
| ![](proposal/sketches/reading-home-r1-c.png) | ![](after/home-light.png) | ![](after/home-light-ax5.png) |

- The built screen matches sketch C. The agent's own pixel comparison found differences of at most one colour step per channel.
- 249 lines ([source](after/ReadingHome.swift)). It contains only the requested content plus one derived line ("12 minutes to go").
- It also covers a "Goal met" state with an icon and words, not colour alone ([render](after/home-goal-met.png)). Dark values are defined, and the agent captured them as a check but marked them "not approved yet" ([render](after/home-dark.png)).
- It wrote the design records: [DECISIONS](after/design/DECISIONS.md), [DESIGN](after/design/DESIGN.md), [INTERACTIONS](after/design/INTERACTIONS.md). It noted that the approval was relayed, and left the screen off the Frozen list until the person sees the final render. These files were copied as the agent wrote them, so their relative links point into its working folder.
- It disclosed one judgement call inside H8: at the largest text sizes, "of 30 min" moves under the number. The proposal had said this would happen if C were picked.
- Listed as not checked: the smallest phone, Reduce Motion, a recording of the press animation, the VoiceOver order, a device.

## Is the result "prettier"?

That's a matter of taste, and not what this example claims. It claims that **every design and product decision went through the person**, and that what was built is what was approved. The no-skill baseline is also on [example 02](../02-partial-approval), where it is refined with the skill.

## Verification

iPhone 18 Pro simulator, iOS 27.2, Light, default text size, status bar 9:41. Both final screens are in the demo app (`-screen home-no-skill`, `-screen home-guided`). Re-capturing them from a clean build gives `IDENTICAL 1206x2622` against the agents' captures.
