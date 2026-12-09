# Contributing

Thanks for helping. This skill is small on purpose: every rule in it should have earned its place in real SwiftUI work.

## What makes a good change

- **A rule that held up in practice.** Describe the situation where an agent went wrong without it, and what the rule changed. "Agents kept moving my approved header when editing a shared style" is evidence; "it would be nice if" is not.
- **Concrete values.** Points, radii, durations, curves, token names. Vague advice ("make it breathe") does not help an agent.
- **General, not product-specific.** Rules must work for any SwiftUI app. Keep brand colours, product names and business logic out.
- **No copied content.** Do not paste text from other skills, books, articles or Apple documentation. Link to sources instead, and only include material you have the right to license under MIT.

## Workflow

1. Open an issue describing the problem and, if possible, a before/after render.
2. Keep `skills/swiftui-guided-design/SKILL.md` short. Detail belongs in `references/`.
3. If you change a behaviour the examples demonstrate, re-run the example and update its renders and notes in `examples/`.
4. Validate the skill before opening a pull request:

   ```bash
   claude plugin validate .                    # if you use Claude Code
   swift skills/swiftui-guided-design/scripts/pixeldiff.swift examples/03-frozen-screen/home-baseline.png examples/03-frozen-screen/home-baseline.png
   ```

5. Add a line to `CHANGELOG.md` under "Unreleased".

## Frontmatter

Keep `SKILL.md` frontmatter to the fields of the [Agent Skills specification](https://agentskills.io/specification) (`name`, `description`, `license`, `compatibility`, `metadata`, `allowed-tools`) so the skill keeps working across agents. `name` must stay equal to the folder name.

## Code of conduct

Be kind, assume good intent, and critique work rather than people.
