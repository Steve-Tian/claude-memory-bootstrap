# Case Study: SaaS company with a multi-project workspace

> A walkthrough of applying this Skill to a non-trivial setup. Details below
> are a fictional company "Acme SaaS" but the structure and decisions reflect
> a real refactor.

---

## Background

A solo developer / small team at "Acme SaaS" has been building several
internal tools and side projects over time. The workspace at
`~/Desktop/projects/` holds:

```
~/Desktop/projects/        ← not a git repo, just a folder
├── billing-platform/         (main product, multi-module, active)
├── customer-portal/          (completed, in maintenance)
├── analytics-pipeline/       (data tooling)
├── archived-v1/              (legacy, do not touch)
├── marketing-site/           (Next.js side project)
├── ebook-tools/              (doc generation scripts)
└── docs-and-notes/           (research material)
```

Each project has its own stack, own conventions, own state.

**Pain points before the bootstrap**:

- Every new Claude Code session re-discovers the stack — "we use FastAPI not Express" 5 sessions in a row.
- When the user says "add a feature", Claude can't tell which of the 6 projects to touch.
- Test credentials (`admin / admin123`) were accidentally committed to the project README. Twice.
- The codebase has stale `.cursorrules` from when the team was considering a different stack — Claude reads it and proposes the wrong tech.

---

## What the bootstrap produced

### Layer 1: User-level (`~/.claude/CLAUDE.md`, 38 lines)

Captures preferences that hold across **every** project:

- Reply in [language].
- Indent 2 spaces (4 for Python).
- Comments in [language].
- Don't proactively write tests, except for billing calculation logic.
- Don't proactively `git push`.
- Use everyday analogies — user is non-technical.

### Layer 2: Workspace-level (`~/Desktop/projects/CLAUDE.md`, ~80 lines)

A *routing* file. The workspace itself isn't a single project, so this layer's
job is:

1. **Tell Claude this is not a git repo**: don't add a Makefile here, don't run build commands from here.
2. **Task routing table**: "user says X → default to project Y".
3. **Cross-project conventions**: when *all* internal tools use the same stack, encode it here once.
4. **Project map**: 1 row per subproject with status (active / reference / archived).

### Layer 3: Per-project (`<project>/CLAUDE.md`, 60-100 lines each)

For the **active** projects (billing-platform, analytics-pipeline, customer-portal),
each gets its own project-level file with:

- Hard constraints with WHY (e.g. "service flushes, route commits — because routes own the transaction boundary").
- Anti-patterns specific to that project ("don't import Django patterns here — this is FastAPI").
- Run-before-done command.
- `@`-references to the project's own spec / design docs.

The **archived** project (archived-v1) gets a 5-line `CLAUDE.md` that says
"this is archived, redirect new features to `billing-platform/`".

### Layer 4: Local (`<project>/CLAUDE.local.md`, ~40 lines per active project)

Holds:

- Test accounts that were previously in the committed README.
- Local DB paths.
- "Current task" placeholder.

**Gitignored automatically** by the bootstrap script.

### Layer 5: Rules (not needed yet)

When billing-platform's CLAUDE.md crossed 200 lines, the per-module rules
(invoice formatting, tax calculation, subscription state machine) got
extracted to `.claude/rules/*.md` with `paths:` frontmatter so they load only
when editing the matching files.

---

## Concrete time saved

After the bootstrap, in a typical week:

- ~15 minutes saved per new session that previously needed re-orientation.
- No more wrong-project edits (Claude routes correctly first try).
- Test credentials no longer in committed history.
- The stale `.cursorrules` file is annotated as "do not trust", preventing
  the wrong-stack proposal trap.

---

## What the bootstrap did **not** do

- Did not touch `ebook-tools/` or `docs-and-notes/` — those are doc-generation
  scripts with no app behavior, so a CLAUDE.md would add overhead without
  helping recall.
- Did not change `marketing-site/`'s existing setup — the side project already
  had a working `CLAUDE.md`; the Skill detected this and asked before
  modifying.
- Did not unify the stack across projects. Each project keeps its actual stack
  (which may differ from the workspace default), recorded honestly in its own
  CLAUDE.md.

---

## Lesson

The point isn't to **uniform-ise** every project. The point is to make
**every project's reality** legible to Claude in the smallest possible amount
of text, layered so personal preferences don't leak into team rules and team
rules don't leak into machine-only secrets.
