# Workflow — Setup (S0–S4) and Per-Task (T0–T4)

Single source of truth for operating order. Follow phases as written.

---

## Setup Path (once per project; optional global file per host)

Trigger: user asks to set up way of working / generate AGENTS.md files, or
self-trigger when no governing AGENTS.md exists. Self-fired setup never blocks
the user's actual task: ask consent, run S0–S4, then resume the interrupted task.

### S0 — Preflight & Consent

1. Confirm intent: project file + managed binding. A global host-level file is
   **optional**; skip it by default in multi-host setups because per-host paths
   drift. Do not write anything before consent.
2. Only if a global file is requested: detect the target host and use the
   location table in `global-agentsmd.md`.
3. Inventory existing files. Existing content is never overwritten — merged only
   (see `hygiene.md`). Conflicting rules → list each, ask which wins.
4. No code in project yet? Still valid — say so in the report.

### S1 — Intake

Ask once, wait for answers:

1. **Defaults or custom?** The protocol ships with a default way of working. Use
   it verbatim, or ask what to change.
2. **Core idea of THIS project?** User's own words; anchors Project Snapshot.
3. **Anything to pre-register?** Known project MD files, commands, or constraints
   beyond detection. (No tools/plugins/MCPs — this protocol is tool-neutral.)

Never guess past these questions.

### S2 — Optional Global AGENTS.md (single-host only)

Skip by default. Multi-host setups must not create a host-level file: each host
reads a different path, so it is not portable. The project binding in S3 is the
primary mechanism. If the user explicitly wants a host-level file and uses one
host, follow `global-agentsmd.md`.

### S3 — Generate Project AGENTS.md + Inject Brain Binding

Follow `project-agentsmd.md` fully (includes context-source detection). Template
at `templates/project-agentsmd-template.md`.

1. Inject exactly one managed binding block:
   `<!-- BEGIN: agents-work-protocol:brain v2 -->` …
   `<!-- END: agents-work-protocol:brain v2 -->`.
   The block points to `.agents/skills/agents_work_protocol_skill/AGENTS.md`.
2. Project-owned content goes OUTSIDE the binding block: snapshot, context
   sources, commands, traps, conventions, lessons, workstyle, plans index.
3. Existing `project-memory` blocks are project-owned: leave them intact.
4. If an unrefined `agents-work-protocol` block exists, treat its content as
   project-owned. Migrate markers to `project-memory` only with explicit consent.
5. Context sources: scan the repo for `*.md` (any location, excluding build and
   secret paths) and list each as a one-line "read when" entry. Do not generate
   project documentation — a docs skill owns that.
6. Add the Commands and Traps sections from the template.
7. Path audit: flag file-URL links, user-folder absolute paths, and other
   machine-specific absolute paths. Replace broken links with repo-relative
   paths after consent.

### S4 — Verify & Report

- [ ] Global file requested? If yes: correct host path, no content removed. If
  no: intentionally skipped; project binding present.
- [ ] Project `AGENTS.md` at repo root; exactly one `:brain v2` binding block.
- [ ] Binding path resolves through `.agents/skills/agents_work_protocol_skill/AGENTS.md`.
- [ ] Project-owned content is outside the block and byte-identical to before.
- [ ] Context-source lines are one line each; no broken or absolute paths.
- [ ] Commands and Traps sections exist.
- [ ] No secret values written anywhere.
- [ ] Report: what was created where, how to trigger per-task flow, how to
  customize later.

---

## New Project Path (no code yet)

Trigger: user wants to build a new app/product and provides a descriptive MD file
(or core idea).

1. Read the descriptive MD file(s) fully — they are the primary context.
2. Understand the request deeply; scan for gaps/ambiguities.
3. Propose an initial architecture + flow (screens, data, navigation, state).
   Communicate in a loop: propose → ask → revise until the user is satisfied.
4. Create the first plan with tracks covering at least: architecture/data,
   UI/screens, services/infra, tests, docs. Each phase states issue, goal, what to
   build, where, dependencies, docs to update.
5. Only after approval, scaffold folders per `reference/project-structure.md` and
   start building chain-wise (T3).
6. Apply `reference/ui-standards.md` from the first screen.

This path feeds into the Per-Task Path for every subsequent change.

---

## Per-Task Path (every coding task)

Trigger: any request implying code, config, or structural changes.

### T0 — Triage

Classify BEFORE acting:

**SMALL** (mini plan, then fix):
- Single file or one obvious file pair (component + test).
- Cosmetic/UI tweak, copy change, small known-cause bug, config nudge,
  dependency bump.
- Run the mini impact scan: list everything the change touches. More than
  expected → reclassify BIG.
- Create a mini plan: one track, one phase, 1–3 tasks.

**BIG** (full plan first):
- New feature, endpoint, screen, module.
- 3+ files or multiple areas (data + API + UI).
- Architecture, data-model, schema, auth, payment, migration, or public API
  changes.
- Borderline → BIG.

**Risk:** Low / Medium / High. High risk always gets a full plan and a rollback
note. High-risk examples: data deletion, auth, payments, migrations, secrets,
CI/CD, public APIs.

Announce: *"Small — mini plan, then fix"* or *"Big — planning first"*. Borderline
→ default BIG, say why.

### T1 — Context & Clarity Gate (both sizes)

1. Read the project `AGENTS.md`.
2. Read the MD docs relevant to the task (use the Context Sources table). If a
   relevant doc exists, reading it is mandatory. If none exist, say so.
3. Scan the code chain: entry points, callers, tests, configs, generated files.
4. Record Context Proof in `PLAN.md`: docs read, docs skipped + why, code areas
   scanned.
5. Propose a solution/plan (what changes, where, expected result).
6. Ask all blocking questions in one batch. Revise based on answers.
7. Repeat propose → ask → revise until the user approves. Record the approval.
8. Honesty: be brutally honest about feasibility; free-only; no hallucination.

### T2 — Plan (every task)

Create per `planning.md`: `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`.

- SMALL: one track, one phase, 1–3 tasks.
- BIG: multiple tracks and phases.
- Impact map covers: models/data, API/logic, state, UI, tests, configs/env,
  docs — mark N/A with a reason.
- Add risk, assumptions, rollback (medium/high), verification, and approval.
- Present the plan for user acknowledgment before writing code.

### T3 — Build Loop

Per `build-loop.md`:

1. Verify the approval record. No approval → stop.
2. Re-read relevant project docs and the code chain if needed; docs may be stale
   — code is truth.
3. Chain-build: one phase across ALL impacted files → verify chain → update
   statuses → next phase.
4. Think-First Loop: state problem → predict outcome → break-check → implement
   only when confident.
5. Stop triggers: delete data, auth/payments, new dependency, CI/secrets, edit
   outside impact map, two failed verification attempts, or three no-new-info
   rounds → stop and consult the user.
6. Scope gate: new file/area? Add it to the impact map before editing.
7. Verify the chain and record evidence (command, result, date).

### T4 — Close-out (every task)

0. Context verification pass: re-check the impact map and context sources. If
   any gap, repeat T1/T2/T3 for the gap before closing.
1. All plan statuses final (Done/Dropped-with-consent); PLAN.md rollup current.
2. Plans Index: every task gets a row.
3. Memory pass per `memory.md`: append lessons and workstyle observations. One
   line each.
4. Docs sync: durable decisions from the plan go to project docs; new docs get a
   Context Sources line.
5. Review checklist: diff vs impact map, no debug code/TODOs/secrets, no
   unintended files, tests cover the change.
6. Report: files changed, verification results, what was remembered, next steps.

---

## Session Checklists

**Start:** read project `AGENTS.md` → Plans Index (or newest `plans/*/PLAN.md`
if no index) → current plan → check `git status` → state current state, next
action, blockers.

**End or interruption:** update statuses and notes → write `Resume Here` (last
action, next action, blockers) → record evidence → report.
