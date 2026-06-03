# Project-level CLAUDE.md Template (`<project>/CLAUDE.md`)

> Team-shared project knowledge, committed to git. Budget: ~100 lines.
> For every line, ask: **would Claude get this right by default? If yes, delete.**

---

```markdown
# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

<One-line positioning: what is this project, who is it for, what is the most distinctive trait>

---

## 0. Do this on session start

1. <Most critical startup action 1: e.g. which doc to read, which status to check>
2. <Most critical startup action 2>
3. <Most critical startup action 3>

## 1. Task routing (multi-module projects only)

| User says | Default target |
|---|---|
| "new feature X" | `<path>` |
| "fix bug Y" | `<path>` |

---

## 2. Tech stack

| Layer | Choice |
|---|---|
| Backend | <stack> |
| Frontend | <stack> |
| Database | <stack> |
| Deploy | <stack> |

**WHY this stack**: <1-2 sentences. Lets Claude generalise consistently to
similar-but-different decisions.>

---

## 3. Hard constraints (real gotchas, each with WHY)

- **<rule 1>**: <what>. **WHY**: <reason>.
- **<rule 2>**: <what>. **WHY**: <reason>.
- <rule 3>: <what>.  ← simple rules don't need WHY
- ...

Common categories to consider:
- Layering / transaction boundaries (who commits?)
- Framework style choices (SQLAlchemy 1 vs 2; Pydantic 1 vs 2; class vs function components)
- Routing / URL ordering conventions
- Delete strategy (soft vs hard)
- API response shape (raw schema vs wrapper)

## 4. Frontend hard constraints (if applicable)

- API client single entry (don't bypass)
- State management choice (Zustand / Redux / Context)
- UI library usage conventions
- Brand colors (**ban framework defaults**)

---

## 5. Run before claiming done

```bash
make verify     # or specific test+lint+build commands
```

<One sentence: not run = not done>

---

## 6. Anti-patterns (explicit "do not")

- Do not <X>, because <reason>.
- Do not <Y>.
- Do not <Z>.

At least 3 entries. The more specific, the better. Useful categories:
- Don't proactively create docs
- Don't introduce abstractions for one-off tasks
- Don't add defensive code for impossible cases
- Don't mix paradigms (e.g. "no Django patterns in this FastAPI project")
- Don't change business rules without consulting the source-of-truth doc

---

## 7. Project map (multi-project / multi-module only)

| Path | Status | Deep reading |
|---|---|---|
| `<path1>` | Primary | `@<path>/CLAUDE.md` |
| `<path2>` | Stable / reference | `@<path>/DESIGN.md` |
| `<path3>` | Historical, no new features | — |

**A subproject's own `CLAUDE.md` overrides this file**.
```

---

## Section pruning guide

| Project type | Required sections | Skippable |
|---|---|---|
| Single repo, single stack | 0, 2, 3, 5, 6 | 1 routing, 7 map |
| Monorepo with multiple modules | 0, 1, 2, 3, 5, 6, 7 | — |
| Multi-project workspace | 0, 1, 2, 6, 7 | 3, 4 (live in subprojects) |
| Docs / scripts project (no backend) | 0, 5, 6 | 2, 3, 4, 7 |
