# Global AGENTS.md — Spec (Optional)

## Purpose

The global AGENTS.md is the user's way of working, loaded in EVERY session on
EVERY project for ONE host. It defines role, discipline, and decision rules —
never project specifics. One file per host.

## Multi-Host Rule

**Optional, and usually skipped.** When the user works with multiple agents
(OpenCode, Antigravity, Claude Code, Gemini CLI, Cursor, etc.), do **not** create
a global file. Each host expects a different path, so a host-level file is not
portable: updating one host silently leaves the others on stale rules.

The portable mechanism is the project-level binding. Every enrolled project's
`AGENTS.md` points at the central brain through
`.agents/skills/agents_work_protocol_skill/AGENTS.md`, which works for any host
that reads project files. Generate a global file only when the user explicitly
asks for one and uses a single host.

## When to Write

- The user explicitly asks for a host-level file and uses a single host.
- Single-host setup path S2 (fresh install of that one host).
- User asks to "update my way of working" for that host — merge additively into
  the marked block.
- Host migration (new CLI installed) — offer the project binding first; generate
  a global file only on request.

## Locations (per host)

| Host | Global file path |
|---|---|
| OpenCode | `~/.config/opencode/AGENTS.md` |
| Claude Code | `~/.claude/CLAUDE.md` |
| Codex CLI | `~/.codex/AGENTS.md` |
| Copilot CLI | `~/.copilot/AGENTS.md` |
| Gemini CLI | `~/.gemini/GEMINI.md` |
| Cursor / Windsurf | per their global rules config |

Multiple hosts installed? Do not generate a global file by default; use the
project binding. If the user insists, ask which single host to configure. Content
is identical; only the path differs. Verify the host's current path before writing.

## Markers

New global blocks use:

```md
<!-- BEGIN: agents-work-protocol:global v2 -->
...
<!-- END: agents-work-protocol:global v2 -->
```

Legacy blocks using `agents-work-protocol v1.2.0` are recognized. Treat their
content as user-owned; replace the markers only with explicit consent. Never
delete the content.

## Rules

1. Merge additively. Existing user content stays byte-identical; generated content
   goes in the marked block. No existing file? Create one with the block + header.
2. Conflicting rules → surface at S0/S2, let the user decide. Never silently override.
3. Keep lean: this file loads every session. Target under ~80 lines.
4. Workstyle Notes starts empty; grows via `memory.md`, one line at a time.
5. Tool-neutral: no references to specific skills, plugins, MCPs, or IDEs.
6. Include the safety rules: additive-only, no secrets, honesty, free-only,
   no hallucination.
7. Small tasks get a mini plan; big tasks get a full plan. Do not say "no plan
   for small tasks."
8. Context: read the relevant docs and the code chain; do not read every file
   blindly and do not skip relevant docs.

## Template

Use `templates/global-agentsmd-template.md`. S1 Q1 may customize wording, but
every section must survive customization.

## Common Mistakes

- Rewriting a whole existing CLAUDE.md/AGENTS.md instead of inserting the marked block.
- Bloating Role/Tooling with prose — this file loads thousands of times.
- Writing project-specific facts here — they belong in the project AGENTS.md.
- Creating a global file in a multi-host setup — use the project binding instead.
- Keeping a v1.2.0 marker without asking the user.
- Saying small tasks need no plan — they get a mini plan.
