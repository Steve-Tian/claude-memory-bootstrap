# Local-level CLAUDE.md Template (`<project>/CLAUDE.local.md`)

> **Must be gitignored**. Holds machine-only information.
> Budget: ~50 lines. Over the budget = time to archive / prune.

---

```markdown
# <project-name> — local working notes

> This file is gitignored. Holds machine-only information.

---

## Test accounts

| Role | Username | Password |
|---|---|---|
| Admin | `<user>` | `<pwd>` |
| <Other role> | `<user>` | `<pwd>` |

## Local services

- Backend: http://127.0.0.1:<port> (Swagger at `/docs`)
- Frontend: http://127.0.0.1:<port>
- Database: `<path/to/db>`

## Local environment

- Python baseline: <version> (see `.python-version`)
- Node baseline: <version> (see `.nvmrc`)
- venv / node_modules path: <path>

## Current work

- *(placeholder: update after each session so the next one resumes cleanly)*
- Paused at: <specific step>
- Next: <smallest next action>

## Frequently used commands

```bash
<command 1>
<command 2>
```

## Debugging tips

- <one-time environment quirk + workaround>
- <common trap + fix>
```

---

## Required follow-up after creating this file

```bash
# Only if this is a git repo
test -d .git && {
  grep -q "^CLAUDE.local.md$" .gitignore 2>/dev/null || {
    printf "\n# Claude Code local memory (personal notes, test accounts — do not commit)\nCLAUDE.local.md\n" >> .gitignore
    echo "Added CLAUDE.local.md to .gitignore"
  }
}
```

---

## Maintenance hints

- Strike completed todos and keep them for ~1 week, then delete.
- "Current work" should reflect the **most recent** pause point only; archive
  older notes to the project's docs.
- File over 50 lines means it's time to prune. Long-stable info (test accounts)
  can persist; "current task" should be reset constantly.
