<p align="center">
  <img src="assets/cover.png" alt="swiftui-guided-design: propose, approve, build, prove" width="100%" />
</p>

<p align="center">
  <a href="https://github.com/zbkkkkz/swiftui-guided-design/stargazers"><img src="https://img.shields.io/github/stars/zbkkkkz/swiftui-guided-design?style=flat" alt="GitHub stars" /></a>
  <a href="https://github.com/zbkkkkz/swiftui-guided-design/releases/latest"><img src="https://img.shields.io/github/v/release/zbkkkkz/swiftui-guided-design?style=flat" alt="Latest release" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/zbkkkkz/swiftui-guided-design?style=flat" alt="MIT license" /></a>
  <a href="https://agentskills.io"><img src="https://img.shields.io/badge/Agent%20Skills-compatible-2e5c42?style=flat" alt="Agent Skills format" /></a>
</p>

# swiftui-guided-design

**AI can design. You stay in control.**

An agent skill for SwiftUI work in Claude Code and Codex. Your agent shows rendered design options before it writes view code. It builds only what you approve, leaves finished screens alone, and proves the result on real simulator renders.

<p align="center">
  <img src="assets/demo.gif" alt="Propose three rendered options, approve option C, build exactly C, check frozen screens pixel by pixel" width="760" />
</p>

```bash
# Claude Code
claude plugin marketplace add zbkkkkz/swiftui-guided-design
claude plugin install swiftui-guided-design@swiftui-guided-design

# Codex (or any agent): copy the skill folder into ~/.agents/skills/
git clone https://github.com/zbkkkkz/swiftui-guided-design
mkdir -p ~/.agents/skills && cp -R swiftui-guided-design/skills/swiftui-guided-design ~/.agents/skills/
```

Then ask your agent for UI work as usual, for example *"Use swiftui-guided-design to redesign the settings screen"*. In Codex, `$swiftui-guided-design` invokes it directly.

## Why

Agents are now decent at producing a SwiftUI screen. The trouble starts when the screen belongs to a real product:

- **They decide for you.** Ask for a screen and you get the agent's taste, shipped straight into your code, with no options and no chance to say no.
- **They invent things.** A theme toggle nobody asked for, a motivational tagline, a footer quote, an extra stat to fill space.
- **They don't stay put.** A "small" change to one screen edits a shared style and quietly shifts a screen you approved last week.
- **They call it done because it compiles.** No render, no recording, no word about what was not checked.

This skill is not a style pack. It is a **workflow**: a short set of rules that turns your agent from a confident freelancer into a careful collaborator.

| Without | With swiftui-guided-design |
|---|---|
| The agent picks a direction and writes it | A numbered proposal with concrete values and rendered options. Nothing is built until you approve IDs |
| "Make it nicer" rewrites everything | Only approved items are built. Feedback on one item changes only that item |
| Shared styles edited to suit one screen | Frozen screens are listed. Shared code is checked with a pixel diff against the approved render |
| "Build succeeded ✅" | Simulator renders, recordings for motion, and a list of what was not verified |

## Examples

Three real runs on the [demo project](demo/), each with its prompt, the agent's actual output and simulator renders. Nothing was retouched.

### 01 · "Build me a screen" → a proposal, not a guess

Same prompt, same model. Without the skill, the agent shipped a finished screen. Along the way it decided on a log sheet, a placeholder cover and extra stats nobody asked for. With the skill, it rendered three options, raised the open questions as **product questions**, and built only option C after approval.

| Without the skill | With: round 1 proposal (no code yet) | With: built after "Go with C" |
|---|---|---|
| <img src="examples/01-new-screen/before-no-skill.png" width="250"> | <img src="examples/01-new-screen/proposal/sketches/reading-home-r1-board.png" width="420"> | <img src="examples/01-new-screen/after/home-light.png" width="250"> |

[Full example →](examples/01-new-screen)

### 02 · Approve some items, reject others

"Make it feel designed and calm" became items H1–H9 with values. The approval was *direction A, but keep the system title (no H2) and keep the ring (no H4)*. The build is exactly that.

| Existing | Direction A as proposed | Built: A without H2 and H4 |
|---|---|---|
| <img src="examples/02-partial-approval/existing.png" width="250"> | <img src="examples/02-partial-approval/proposal/sketches/home-r1-a.png" width="250"> | <img src="examples/02-partial-approval/after/home-light.png" width="250"> |

[Full example →](examples/02-partial-approval)

### 03 · A small change next to a frozen screen

Codex was asked for an orange Save button on one screen. Home, which is frozen, uses the same button style. Without the skill, Codex added parameters to the shared style. With it, Codex read the Frozen list, made a screen-local style and logged the decision. In both runs Home stayed pixel-identical; the example says so plainly rather than claiming a rescue.

| Log screen, without | Log screen, with | Frozen Home, both runs |
|---|---|---|
| <img src="examples/03-frozen-screen/log-no-skill.png" width="250"> | <img src="examples/03-frozen-screen/log-with-skill.png" width="250"> | <img src="examples/03-frozen-screen/home-baseline.png" width="250"><br>`IDENTICAL 1206x2622` |

[Full example →](examples/03-frozen-screen)

## How it works

```
 Propose ──► you pick IDs ──► Build (only those) ──► Prove (renders, pixel diff) ──► Frozen
    ▲                                                                                  │
    └────────────────────── any later change to a frozen screen ◄──────────────────────┘
```

| Mode | When | Edits app UI? |
|---|---|---|
| **Propose** | Any change to how something looks or moves, including "build me a new screen" | No. Proposal and sketches only |
| **Build** | You named approved item IDs, or asked for one exact local change | Only those items |
| **Review** | You asked for a critique | No |
| **Restore** | Back to the approved state | Always allowed |

The skill keeps three plain Markdown files in your project, created from [templates](skills/swiftui-guided-design/templates/):

- `DESIGN.md`: the values you actually ship, per object, with links to code.
- `DECISIONS.md`: a **Frozen** list and an approval ledger in your own words, rejected directions included, so the next agent doesn't retry them.
- `INTERACTIONS.md`: interactions from the user's action outwards, including the cases a quick check misses.

## What's inside

```
skills/swiftui-guided-design/
├── SKILL.md                     # the workflow (≈100 lines)
├── references/
│   ├── proposal-format.md       # numbered items, sketch boards, rounds
│   ├── approval-and-freeze.md   # ledger, Frozen list, pixel identity, causes of drift
│   ├── swiftui-craft.md         # tokens, light, concentric radii, type, layout by space, states, a11y
│   ├── motion.md                # interaction contracts, interruptible motion, starting values
│   └── verification.md          # evidence ladder, reproducible simulator captures
├── templates/                   # DESIGN.md, DECISIONS.md, INTERACTIONS.md, PROPOSAL.md
├── scripts/
│   ├── pixeldiff.swift          # dependency-free pixel identity check (macOS)
│   └── capture.sh               # reproducible simulator screenshots via simctl
└── agents/openai.yaml           # Codex display metadata
```

## Install options

**Claude Code plugin** (recommended; the skill updates with the plugin):

```bash
claude plugin marketplace add zbkkkkz/swiftui-guided-design
claude plugin install swiftui-guided-design@swiftui-guided-design            # every project
claude plugin install swiftui-guided-design@swiftui-guided-design --scope project   # this repo, shared with your team
```

Inside a session you can use `/plugin marketplace add zbkkkkz/swiftui-guided-design` instead, then `/reload-plugins`.

**Claude Code, plain copy:** copy `skills/swiftui-guided-design` into `~/.claude/skills/` or your project's `.claude/skills/`.

**Codex:** copy `skills/swiftui-guided-design` into `~/.agents/skills/` (all projects) or `.agents/skills/` in your repository. Restart Codex, then use `$swiftui-guided-design` or just ask for UI work.

**skills CLI** ([vercel-labs/skills](https://github.com/vercel-labs/skills)):

```bash
npx skills add zbkkkkz/swiftui-guided-design -a claude-code -a codex
```

## Compatibility

Tested on macOS with Xcode 27.2 and the iOS 27.2 simulator, December 2026. Only what is listed here was checked.

| Agent | Version | What was verified |
|---|---|---|
| Claude Code | 2.1.335 | `claude plugin validate .` passes. Installing from GitHub with `claude plugin marketplace add zbkkkkz/swiftui-guided-design` and `claude plugin install … --scope local` works, and the plugin shows as enabled. Examples 01 and 02 ran in Claude Code subagents (Opus 5.5) following `SKILL.md` from the project's `.claude/skills/` |
| Codex CLI | 0.174.0-alpha.17 | Discovers the skill in a project's `.agents/skills/` and applies it without being named (example 03, plus an early run of example 01) |
| skills CLI (vercel-labs) | 1.10.1 | `npx skills add zbkkkkz/swiftui-guided-design -a claude-code -a codex -y` installs into `.claude/skills/` and `.agents/skills/` |
| Other Agent Skills clients | — | Not tested. The frontmatter uses only fields from the [Agent Skills spec](https://agentskills.io/specification) |

Known gap: an early version of the skill let Codex treat "build the home screen" as approval and skip the proposal. That rule was tightened in 1.0.0 (a request to build a new screen is not approval of its design), and the Claude runs follow it. The tightened version has not yet been re-run on Codex.

## Requirements

- A SwiftUI project for iOS. The rules are about iOS phone screens first; iPad, Mac and other platforms are only covered by the general layout rules.
- Xcode and a simulator for renders. `pixeldiff.swift` and `capture.sh` need macOS.

## Where it comes from

The rules are distilled from the design process of a real SwiftUI iOS app in active development. Over many rounds of proposals, rejections and approvals, the same failure modes kept coming back. These rules are what stopped them. Product-specific details, branding and code were left out; only the workflow and the general craft rules are here. The repository contains no material from other skills or design systems.

## Contributing

Issues and pull requests are welcome. Rules need evidence from real use; see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
