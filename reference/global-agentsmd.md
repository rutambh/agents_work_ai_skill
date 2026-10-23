# Global AGENTS.md — Spec

## Purpose

The global AGENTS.md is the user's way of working, loaded in EVERY session on EVERY project. Defines role, discipline, and decision rules — never project specifics. One file per host.

## When to Write

- Setup path S2 (fresh install or first host).
- User asks to "update my way of working" — merge additively into the marked block.
- Host migration (new CLI installed) — offer to generate for new location.

## Locations (per host)

| Host | Global file path |
|---|---|
| OpenCode | `~/.config/opencode/AGENTS.md` |
| Claude Code | `~/.claude/CLAUDE.md` |
| Codex CLI | `~/.codex/AGENTS.md` |
| Copilot CLI | `~/.copilot/AGENTS.md` |
| Gemini CLI | `~/.gemini/GEMINI.md` |
| Cursor / Windsurf | per their global rules config |

Multiple hosts installed? Ask which to generate for. Content identical; only path differs.

## Rules

1. Merge additively. Existing user content stays byte-identical; generated content goes in a marked block (`<!-- BEGIN: agents-work-protocol v1.1.0 -->` … `<!-- END: agents-work-protocol -->`). No existing file? Create one with just the block + header.
2. Conflicting rules → surface at S0/S2, let user decide. Never silently override.
3. Keep lean: this file loads every session. Target under ~80 lines.
4. Workstyle Notes starts empty; grows via `memory.md`, one line at a time.
5. Tool-neutral: no references to specific skills, plugins, MCPs, or IDEs.

## Template

Use the template at `templates/global-agentsmd-template.md`. The template encodes all Hard Rules. S1 Q1 may customize wording, but every section must survive customization.

## Common Mistakes

- Rewriting a whole existing CLAUDE.md/AGENTS.md instead of inserting the marked block.
- Bloating Role/Tooling with prose — this file loads thousands of times; every line costs context.
- Writing project-specific facts here — they belong in the project AGENTS.md.
