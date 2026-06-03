# Packaging workflows / perspectives as Skills — Checklist

> Use when the user asks "package this workflow / role as a Skill".
> The difference between CLAUDE.md and a Skill:
> - **CLAUDE.md** loads on every conversation.
> - **A Skill** triggers on demand, based on the `description` matching the user's request.
>
> Skills are for: complex workflows, professional perspective role-play, methodology used only sometimes.

---

## Skill file structure

```
skills/<skill-name>/
├── SKILL.md              # main file, with frontmatter trigger
└── references/           # optional: deep docs loaded only when the Skill triggers
    ├── <ref1>.md
    └── <ref2>.md
```

## Required frontmatter for SKILL.md

```yaml
---
name: <skill-name>                   # lowercase, hyphenated
description: |
  <2-3 sentences explaining what this Skill does.>
  Trigger when the user says: "<trigger 1>", "<trigger 2>", "<trigger 3>".
---
```

**The `description` field is the trigger**. Claude Code uses it to decide
"does the user's current request match this Skill?". So:

- ✅ List concrete trigger phrases (real things the user might say).
- ✅ Specify when this Skill applies (and when it does not).
- ❌ Don't write marketing copy ("the most powerful X").

---

## SKILL.md body should contain

1. **What to do immediately on trigger** (first 3-5 steps, concrete tool calls)
2. **Core methodology** (what distinguishes this Skill from Claude's default behavior)
3. **Standard workflow** (Step 1 / 2 / 3...)
4. **Verification checklist** (what counts as "done well")
5. **Common mistakes** (errors users tend to hit when first using the Skill)
6. **References list** (pointers into `references/`)

---

## Acceptance: is the Skill ready?

- [ ] Frontmatter `description` lists ≥3 concrete trigger phrases
- [ ] "Immediately do" has ≤5 steps, each directly executable
- [ ] Clear statement of when **not** to use this Skill
- [ ] Long documents are in `references/`, not inline in SKILL.md (progressive disclosure)
- [ ] SKILL.md main file < 200 lines
- [ ] At least one concrete usage example

---

## Naming conventions

- Skill directory: lowercase + hyphens: `claude-memory-bootstrap`, `prd-from-pdf`
- Name should describe **what it does**, not **what it is**:
  - ✅ `prd-from-pdf`, `migration-author`, `brand-color-checker`
  - ❌ `helper`, `utils`, `my-tool`

---

## When to **extract** content from CLAUDE.md into a Skill

Move content from CLAUDE.md to a Skill if **any** of:

- It's only needed in specific scenarios (not every task)
- It's longer than 30 lines
- It's a complete workflow (steps + acceptance criteria)
- It's a perspective / role-play (e.g. "review this with X's lens")
- It's reusable across multiple projects but doesn't belong to any one of them

Keep in CLAUDE.md: things needed **every** session.
Move to a Skill: things needed **sometimes**.
