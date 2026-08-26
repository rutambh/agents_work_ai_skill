# Workflow — Setup Path (S0–S4) and Per-Task Path (T0–T4)

This file is the single source of truth for operating order. Follow the phases as written; every decision rule lives here.

---

## Setup Path (runs once per machine, once per project)

Trigger: user asks to install/set up the way of working, generate AGENTS.md files, or "make my agent work like me". Also self-trigger when you are about to start a task and discover no governing AGENTS.md exists. Self-fired setup never blocks the user's actual task: ask whether to run full intake first or generate with defaults immediately (customize later) — either way, resume the interrupted task as soon as S2/S3 complete.

### S0 — Preflight & Consent

1. Confirm intent with the user: *"I'll set up your agent's way of working: a global AGENTS.md (how I work everywhere) and a project AGENTS.md (how I work on this repo). Continue?"* Do not write anything before consent.
2. Detect the host(s) in play: OpenCode (`~/.config/opencode/`), Claude Code (`~/.claude/`), Codex CLI (`~/.codex/`), Gemini CLI (`~/.gemini/`), Copilot CLI, Cursor/Windsurf. Full location table in `global-agentsmd.md`.
3. Inventory existing files: global agents/rules files for each host; `AGENTS.md` / `CLAUDE.md` at the repo root. Existing content is never overwritten — only merged into (see `hygiene.md`). If a conflicting rule already exists in an existing file, list it and ask which wins.
4. If the target folder has no real code and no user answers, this is still valid — setup works for brand-new projects too. Say so in the report instead of failing.

### S1 — Intake

Ask, then wait. Batch into one message:

- **Q1 — Defaults or custom?** The protocol ships with the default way of working (senior-dev role, clarity gate, size triage, plans folder, chain building, think-first loop). Offer it verbatim, or ask what to change.
- **Q2 — Core idea of THIS project?** Captured in the user's own words; anchors the Project Snapshot section.
- **Q3 — Anything to pre-register?** Known skills/MCPs/plugins/tools the user wants listed in the Registry beyond what detection finds.

Never guess past these. If the user says "just use defaults", Q1 is answered; Q2 still needs at least one sentence (or an explicit "leave snapshot empty").

### S2 — Generate Global AGENTS.md

Follow `global-agentsmd.md`: pick the right per-host path, merge additively if a file exists (marked generated block), or create minimal otherwise. The template encodes: senior-dev role, docs-first reading, clarity gate, size triage, PLAN discipline (plans folder, tracks → phases → tasks with statuses), BUILD discipline (tools first, chain building, think-first loop with the 3-round stop), tooling preference, workstyle notes section.

### S3 — Generate Project AGENTS.md

Follow `project-agentsmd.md`: create/update `<repo-root>/AGENTS.md` with Project Snapshot, Registry (one line per detected skill/MCP/plugin/doc), Lessons & Common Fixes, User Workstyle, Plans Index. If a `CLAUDE.md` exists, mirror only the appended registry/memory lines there, append-only.

Detection pass for the Registry: scan for skill folders (`~/.claude/skills`, `~/.config/opencode/skills`, `~/.agents/skills`), MCP configs, plugin manifests, lockfiles/markers for stack tooling. One line each: name — what it provides / when to reach for it.

### S4 — Verify & Report

Checklist:

- [ ] Global file exists at the correct host path(es); no pre-existing user content removed or rewritten.
- [ ] Project `AGENTS.md` exists at repo root; registry lines are one line each.
- [ ] Every generated/appended block is visibly marked as protocol-managed.
- [ ] No secret values written anywhere.
- [ ] Report to user: what was created where, what was merged vs created, how to trigger the per-task flow ("just give me a task"), how to customize later ("edit the marked sections" or "update my way of working").

Setup ends. Per-task path now governs all future work via the generated files + this skill.

---

## Per-Task Path (every coding task, forever)

Trigger: any request that implies changing code, config, docs-as-part-of-a-feature, or project structure.

### T0 — Triage

Classify BEFORE acting. Decision rule:

**SMALL** (fix immediately, no plan file):
- Single file or one obvious file pair (e.g., component + its test).
- Cosmetic/UI tweak, copy change, small bug with known cause, config nudge, dependency bump.
- Even so, run the **mini impact scan**: mentally list everything the change touches. If more than expected shows up, it is actually BIG — reclassify.

**BIG** (full plan first):
- New feature, endpoint, screen, module.
- Any change spanning 3+ files or multiple areas (data + API + UI).
- Architecture, data-model, schema, auth, or payment changes.
- Anything where a mistake costs real rework.

Announce the classification in one line: *"Small — fixing directly"* or *"Big — planning first"*. If genuinely borderline, ask the user; default to BIG when unsure, but say why.

### T1 — Clarity Gate (applies to BOTH sizes)

1. Read the project's docs/md files relevant to the task. Project AGENTS.md Registry tells you which. No docs at all? Ask the user for the core project idea and build understanding from their answer plus a targeted repo scan.
2. Ask every open question now, batched. If answers leave doubt, ask again. Do not proceed until you can state in 1–3 sentences: what will change, why, and what success looks like.
3. For SMALL tasks this gate may collapse to zero questions — fine. It may not be skipped silently; confirm understanding even if only internally stated.

### T2 — Plan (BIG only)

Create the plan per `planning.md` exactly: `plans/YYYY-MM-DD_<slug>/` containing `PLAN.md` (problem statement, goals/non-goals, impact map across ALL affected areas, track table with status rollup, decisions log, open questions) plus one `TRACK-N_<name>.md` per work stream (phases → small tasks, task-level status).

Rules:
- The impact map must cover models/data, API/business logic, state, UI, tests, configs/env, docs — explicitly marking N/A areas.
- Present the plan to the user for acknowledgment before writing code. Adjust on feedback; log accepted deviations in Decisions.
- SMALL tasks skip T2 entirely.

### T3 — Build Loop

Per `build-loop.md`:

1. Scan available skills/MCPs/plugins; use what genuinely helps; note usage in the active track file.
2. Chain-build: complete one phase of one track across ALL its impacted files, verify that chain once (lint/typecheck/build/tests as applicable), update statuses, move to the next.
3. Think-First Loop before every change set: state problem → predict outcome → break-check impacted surfaces → implement only when confident.
4. Hard stop: 3 rethink rounds with no new information → stop, record findings in the track's Notes, present options to the user.
5. Interruption-safe by construction: statuses updated the moment a subtask finishes (see `hygiene.md` § Resumption).

### T4 — Close-out

Mandatory every task, small or big:

1. All touched plan statuses final (Done/Dropped-with-consent); PLAN.md rollup current.
2. Plans Index in project AGENTS.md — BIG tasks: row added at T2 creation is marked Done here. SMALL tasks: Plans Index stays untouched (no noise rows).
3. Memory pass per `memory.md`: append Lessons & Common Fixes entries (symptom → root cause → fix) and User Workstyle observations learned this task. One line each.
4. Report to user: what changed (files), verification results, what was remembered, next steps if any.

No task ends with statuses stale or memory unrecorded. That is the whole point of the protocol.
