# Examples

Real runs on the [demo project](../demo), not mock-ups. Each folder has the exact prompt, what the agent produced (proposals, diffs), and simulator renders captured with [`capture.sh`](../skills/swiftui-guided-design/scripts/capture.sh) on an iPhone 18 Pro simulator (iOS 27.2).

| # | What it shows | Agent |
|---|---|---|
| [01](01-new-screen) | "Build me a screen" gets a proposal with rendered options instead of the agent's guess | Claude (Opus 5.5) |
| [02](02-partial-approval) | Refining an existing screen: only the approved items are built; rejected ones stay exactly as they were | Claude (Opus 5.5) |
| [03](03-frozen-screen) | A small change next to a frozen screen: shared code untouched, decision logged, pixel diff | Codex CLI |

**How the runs were made.** "Without the skill" means the same prompt in a fresh copy of the project with no skill installed, and the agent was told not to use any other skill. "With the skill" means this skill was the only one the agent used. In examples 01 and 02 the agent was a Claude Code subagent that loaded `SKILL.md` from the project's `.claude/skills/` folder. Example 03 used Codex CLI with the skill in `.agents/skills/`. Approvals were given by the repository author, playing the product owner; their exact words are quoted in each example.

Agents are not deterministic. Re-running a prompt gives a different design, but the workflow should hold: a proposal before code, only approved items built, and frozen screens left unchanged.
