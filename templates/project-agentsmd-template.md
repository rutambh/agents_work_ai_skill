# <project-name> — Agent Context

<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*` the task needs.
If the brain path is missing: STOP and ask the user to install/update `agents-work-protocol`; do not improvise.
Fallback rules: read relevant docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->

## Project Snapshot

Core idea (owner's words): "<intake Q2 answer>"
Stack: <detected markers — language, framework, package manager>
Run/build/test: <commands discovered from manifests, else "not yet documented">
Out of scope: <explicitly excluded areas, if any>

## Context Sources (project MD files/documents)

Read the docs relevant to the task, not every file blindly. If a relevant doc
exists, reading it is mandatory. One line each:

| Path | Read when |
|---|---|
| `docs/INDEX.md` | Navigation hub — read first |
| `<path>.md` | <one line — read when…> |

Project documentation generation is handled by a separate docs skill; this
protocol only consumes it.

## Commands

Copy exact commands from the repo. Never invent one.

- Install: `<command>`
- Lint: `<command>`
- Typecheck: `<command>`
- Build: `<command>`
- Test: `<command>`
- Run: `<command>`

## Traps

- Generated files: `<paths — do not hand-edit>`
- Lockfiles: `<paths — do not hand-edit>`
- Legacy folders: `<paths — read-only>`
- Do not run: `<dangerous commands>`

## Key Conventions & Constraints

- <project-specific rules, commands, gotchas>

## Lessons & Common Fixes

[area] symptom → root cause → fix

## User Workstyle

<one-liners about how this user works on THIS project>

## Plans Index

| Date | Plan | Tracks | Status |
|---|---|---|---|
| YYYY-MM-DD | `plans/YYYY-MM-DD_slug/` | <tracks> | `[ ]` |
