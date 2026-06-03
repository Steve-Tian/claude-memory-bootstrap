# User-level CLAUDE.md Template (`~/.claude/CLAUDE.md`)

> Personal preferences that apply to **every project**. Not stack-specific.
> Budget: ~50 lines. Every extra line costs context in every project, every session.

---

```markdown
# Personal preferences (user-level, applies to all projects)

> Located at `~/.claude/CLAUDE.md`. Applies to **all projects**.
> Project-specific rules live in each project's own `CLAUDE.md`,
> and **project level overrides this file**.

---

## Communication

- Reply in [English / Chinese / mixed].
- Tone [concise / medium / detailed]: lead with the conclusion + plan,
  then [one line / one-two sentences / a paragraph] explaining key decisions.
- When explaining technical concepts, assume I'm [a developer / not technical],
  [use direct terms / use everyday analogies].

## Code style

- Indent: [2 spaces / 4 spaces / Tab].
- Code comments in [English / Chinese], identifiers always in English.
- Git commit messages in [English / Chinese],
  [one short sentence / standard Conventional Commits].

## Test policy

- Default: [never proactive / proactive on critical logic / always proactive].
- Proactive exceptions (be specific):
  - <e.g. business formulas, payment processing, permission checks>

## Work habits

- Always `git status` before editing.
- Don't proactively create README / docs / inline comment files unless asked.
- Don't add defensive code for "this can't happen" cases.
- Don't introduce abstractions for one-off tasks.
- For key decisions, state the WHY in one or two sentences.

## Tools and environment

- OS: [macOS / Linux / Windows]
- Shell: [zsh / bash / fish]
- Editor: [VS Code / Cursor / Vim / ...]
- Package managers: [Python: uv/pip/poetry] [Node: npm/pnpm/yarn]

## About me (optional)

- Background: <decides whether Claude uses analogies>
- Main project types: <calibrates Claude's default assumptions>
```

---

## Standard preference-collection questions (use `AskUserQuestion`)

```yaml
Q1 - Test policy:
  options:
    - Never proactive (recommended)
    - Proactive for critical business logic only
    - Always proactive

Q2 - Reply tone:
  options:
    - Concise, no preamble
    - Medium, with explanations
    - Detailed, walk through the reasoning

Q3 - Code comment language:
  options:
    - English (default)
    - Chinese
    - Mixed (comments in user's language, commits in English)

Q4 - Indent:
  options:
    - 2 spaces (default for most languages)
    - 4 spaces (default for Python)
    - Tab
```

---

## Bilingual note

Both the English and Chinese versions of this template exist. Pick whichever
matches the user's preferred reading language. The actual `~/.claude/CLAUDE.md`
should be in whichever language the user will read most comfortably (Claude
reads both equally well).
