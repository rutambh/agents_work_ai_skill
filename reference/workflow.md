# Workflow — Setup Path (S0–S4) and Per-Task Path (T0–T4)

Single source of truth for operating order. Follow phases as written.

---

## Setup Path (once per machine, once per project)

Trigger: user asks to set up way of working / generate AGENTS.md files, or self-trigger when no governing AGENTS.md exists. Self-fired setup never blocks the user's actual task: ask whether to run full intake or generate with defaults — resume the interrupted task once S2/S3 complete.

### S0 — Preflight & Consent

1. Confirm intent: global file (how I work everywhere) + project file (how I work here). Do not write anything before consent.
2. Detect hosts: OpenCode, Claude Code, Codex CLI, Gemini CLI, Copilot CLI, Cursor/Windsurf. Location table in `global-agentsmd.md`.
3. Inventory existing files. Existing content is never overwritten — merged only (see `hygiene.md`). Conflicting rules → list each, ask which wins.
4. No code in project yet? Still valid — say so in report.

### S1 — Intake

Ask once, wait for answers:

1. **Defaults or custom?** Protocol ships with a default way of working. Use it verbatim, or ask what to change.
2. **Core idea of THIS project?** User's own words; anchors Project Snapshot. At minimum one sentence (or explicit "leave empty").
3. **Anything to pre-register?** Known project MD files or constraints beyond what detection finds. (No tools/plugins/MCPs — this protocol is tool-neutral.)

Never guess past these questions.

### S2 — Generate Global AGENTS.md

Follow `global-agentsmd.md`: pick the right per-host path, merge additively if file exists (marked block), or create minimal. Template at `templates/global-agentsmd-template.md`.

### S3 — Generate Project AGENTS.md

Follow `project-agentsmd.md` fully (includes context-source detection). Template at `templates/project-agentsmd-template.md`.

Context sources: scan the repo for `*.md` (any location, excluding build/secret paths) and list each as a one-line "read when" entry. Do not generate project documentation — a separate docs skill owns that.

### S4 — Verify & Report

Checklist:

- [ ] Global file at correct host path(es); no pre-existing content removed.
- [ ] Project `AGENTS.md` at repo root; context-source lines one line each.
- [ ] Generated blocks visibly marked as protocol-managed.
- [ ] No secret values written anywhere.
- [ ] Report: what was created where, how to trigger per-task flow, how to customize later.

---

## New Project Path (no code yet)

Trigger: user wants to build a new app/product and provides a descriptive MD file (or core idea).

1. Read the descriptive MD file(s) fully — they are the primary context. No code exists yet, so docs are the source of truth.
2. Understand the request deeply; scan for gaps/ambiguities.
3. Propose an initial architecture + flow (screens, data, navigation, state). Communicate in a loop: propose -> ask -> revise until the user is satisfied.
4. Create the first plan in `plans/` with tracks covering at least: architecture/data, UI/screens, services/infra, tests, docs. Each phase MD states issue/goal, what to build, where, dependencies, docs to update.
5. Only after approval, scaffold folders per `reference/project-structure.md` and start building chain-wise (T3).
6. Apply `reference/ui-standards.md` from the first screen.

This path feeds into the Per-Task Path for every subsequent change.

---

## Per-Task Path (every coding task, forever)

Trigger: any request implying code, config, or structural changes.

### T0 — Triage

Classify BEFORE acting:

**SMALL** (mini plan, then fix):
- Single file or one obvious file pair (component + test).
- Cosmetic/UI tweak, copy change, small known-cause bug, config nudge, dependency bump.
- Run the **mini impact scan**: list everything the change touches. More than expected → reclassify BIG.
- Still creates a compact `plans/` entry (single track, single phase) before coding.

**BIG** (full plan first):
- New feature, endpoint, screen, module.
- 3+ files or multiple areas (data + API + UI).
- Architecture, data-model, schema, auth, or payment changes.

Announce: *"Small — planning (mini), then fixing"* or *"Big — planning first"*. Borderline → default BIG, say why.

Every task (SMALL or BIG) gets a `plans/` entry. No untracked work.

### T1 — Context & Clarity Gate (both sizes)

1. Read ALL project MD files/documents (any location) and scan the codebase chain. Docs may be stale - code is truth.
2. Propose a solution/plan (what changes, where, expected result).
3. Ask all open questions batched. Revise the solution/plan based on answers.
4. Repeat propose -> ask -> revise until the user is satisfied/approves.
5. Only after approval, proceed to planning/building. SMALL tasks use a compact proposal but still require approval.
6. Honesty: be brutally honest about feasibility; free-only (no paid/third-party); no hallucination (verified context only).

### T2 — Plan (every task)

Create per `planning.md`: `plans/YYYY-MM-DD_<slug>/` with `PLAN.md` + `TRACK-N_<name>.md` files.

- SMALL: one track, one phase, minimal tasks.
- BIG: multiple tracks, multiple phases.
- Impact map must cover: models/data, API/logic, state, UI, tests, configs/env, docs — mark N/A with reason.
- Each phase MD states: issue, what to fix, where to fix, dependent changes, docs to update (if any).
- Present plan for user acknowledgment before writing code.

### T3 — Build Loop

Per `build-loop.md`:

1. Re-read relevant project MD files and code chain if needed; docs may be stale - code is truth.
2. Chain-build: one phase across ALL impacted files → verify chain → update statuses → next phase.
3. Think-First Loop: state problem → predict outcome → break-check → implement only when confident.
4. 3 no-new-info rethink rounds → stop, record findings, present options to user.
5. Bug focus: solve the actual issue first, dependent bugs next, fallback only if needed.

### T4 — Close-out (every task, small or big)

0. Context verification pass: re-check impact map and context sources. If any gap, repeat T1/T2/T3 for the gap before closing.
1. All plan statuses final (Done/Dropped-with-consent); PLAN.md rollup current.
2. Plans Index: every task gets a row.
3. Memory pass per `memory.md`: append lessons and workstyle observations. One line each.
4. Update docs/plans last (double surety) only after verification passes.
5. Report: files changed, verification results, what was remembered, next steps.
