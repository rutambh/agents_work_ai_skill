# <project-name> — Agent Context

<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*.md` the task needs.
If the brain path is missing: STOP and ask the user to run `enroll.ps1`; do not improvise.
Fallback rules: read docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->

## Project Snapshot
Core idea (owner's words): "<intake Q2 answer>"
Stack: <detected markers — language, framework, package manager>
Run/build/test: <commands discovered from manifests, else "not yet documented">
Out of scope: <explicitly excluded areas, if any>

## Context Sources (project MD files/documents)
All project MD files/documents (any location). Read all for understanding; docs may be stale — code is truth. One line each:

| Path | Read when |
|---|---|
| `docs/INDEX.md` | Navigation hub — read first |
| `<path>.md` | <one line — read when…> |

Project documentation generation is handled by a separate docs skill; this protocol only consumes it.

## Key Conventions & Constraints
- <project-specific rules, commands, gotchas>

## Lessons & Common Fixes
[area] symptom → root cause → fix

## User Workstyle
<one-liners about how this user works on THIS project>

## Plans Index
| Date | Task (plans/ folder) | Tracks | Status |
|---|---|---|---|
