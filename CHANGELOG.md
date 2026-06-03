# Changelog

All notable changes to this skill will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-06-03

### Added
- Initial release of `claude-memory-bootstrap` Claude Code Skill.
- `SKILL.md` (EN) + `SKILL.zh-CN.md` (中文) — auto-triggered workflow for building a Claude memory system.
- Five layered CLAUDE.md templates under `references/`, bilingual.
- A neutral SaaS monorepo case study under `examples/`.
- `install.sh` one-line installer to `~/.claude/skills/`.

### Methodology
- Based on the five-layer memory architecture documented in the official
  Claude Code memory system, refined with the **Less-is-More / Specific-over-Generic /
  WHY-WHAT-HOW / Progressive Disclosure** principles popularized by Huang Jia's
  *Claude Code 工程化实战* column on GeekBang.
