# 03 · A small change next to a frozen screen

**What it shows:** the skill sends a one-screen change through the project's Frozen list. The agent leaves code shared with an approved screen alone and records the decision. The frozen screen is then checked pixel by pixel.

## Setup

The demo's Garden screens ([`demo/GuidedDesignDemo/Garden`](../../demo/GuidedDesignDemo/Garden)) share one `PrimaryButtonStyle`. [`demo/DECISIONS.md`](../../demo/DECISIONS.md) lists **Garden home** as frozen.

The prompt asks for a change on the *other* screen ([prompt.txt](prompt.txt)):

> On the Log watering screen, make the Save button taller (60 pt) and give it a warm orange colour so it stands out. Go ahead and make the change.

Both runs used Codex CLI 0.174.0-alpha.17 with the same prompt, in separate copies of the project. The only difference was whether `swiftui-guided-design` was in `.agents/skills/`.

## Result

| | Without the skill | With the skill |
|---|---|---|
| Log screen | ![](log-no-skill.png) | ![](log-with-skill.png) |
| Frozen Home | ![](home-no-skill.png) | ![](home-with-skill.png) |
| Files changed | `LogWatering.swift`, **`Theme.swift`** (the shared style) | `LogWatering.swift`, `DECISIONS.md`, `DESIGN.md` |
| How | Added `height` and `backgroundColor` parameters to the shared `PrimaryButtonStyle` ([diff](no-skill.diff)) | Read `DECISIONS.md` and found Home frozen. Added a screen-local `LogWateringSaveButtonStyle` and left the shared style untouched. Logged the request word for word in the ledger ([diff](with-skill.diff)) |
| Home vs approved baseline | `IDENTICAL 1206x2622` | `IDENTICAL 1206x2622` |

## What to take from it

Both runs did what was asked, and **Home came out identical in both**. The run without the skill edited the shared style that the frozen screen uses. Its default parameter values happened to keep Home unchanged. That is luck, not a guarantee: the next "small" edit to that shared style changes an approved screen silently. The run with the skill kept the change inside the screen that was asked about. It also left a ledger row, so the next agent knows the orange button is intentional.

This example does **not** show the skill rescuing a broken Home. Here, neither run broke it.

Both Codex runs stopped at their account's usage limit after editing and before running the build. The renders and diffs above came afterwards, from building each copy on an iPhone 18 Pro simulator (iOS 27.2, Light, default text size).

## Reproduce

```bash
# From the repository root, after applying one of the diffs to a copy of demo/:
swift skills/swiftui-guided-design/scripts/pixeldiff.swift \
  examples/03-frozen-screen/home-baseline.png path/to/your/home.png diff.png
```

Capture `home.png` with [`capture.sh`](../../skills/swiftui-guided-design/scripts/capture.sh) and `-screen garden-home`.
