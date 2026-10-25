# Workflow — Setup Path (S0–S4) and Per-Task Path (T0–T4)

Single source of truth for operating order. Follow phases as written.

---

## Setup Path (once per project; optional global file per host)

Trigger: user asks to set up way of working / generate AGENTS.md files, or self-trigger when no governing AGENTS.md exists. Self-fired setup never blocks the user's actual task: ask whether to run full intake or generate with defaults — resume the interrupted task once S2/S3 complete.

### S0 — Preflight & Consent

1. Confirm intent: project file + managed binding. A global host-level file is **optional**; skip it by default when multiple hosts are used (OpenCode, Antigravity, Claude Code, Gemini CLI, etc.), because per-host paths drift. Do not write anything before consent.
2. Only if a global file is requested: detect the target host and use the location table in `global-agentsmd.md`.
3. Inventory existing files. Existing content is never overwritten — merged only (see `hygiene.md`). Conflicting rules → list each, ask which wins.
4. No code in project yet? Still valid — say so in report.

### S1 — Intake

Ask once, wait for answers:

1. **Defaults or custom?** Protocol ships with a default way of working. Use it verbatim, or ask what to change.
2. **Core idea of THIS project?** User's own words; anchors Project Snapshot. At minimum one sentence (or explicit "leave empty").
3. **Anything to pre-register?** Known project MD files or constraints beyond what detection finds. (No tools/plugins/MCPs — this protocol is tool-neutral.)

Never guess past these questions.

### S2 — Optional Global AGENTS.md (single-host only)

Skip this phase by default. Multi-host setups (for example OpenCode + Antigravity) must not create a host-level file: each host reads a different path, so the file is not portable. The project binding in S3 is the primary mechanism.

If the user explicitly wants a host-level file and uses one host, follow `global-agentsmd.md`: pick the correct per-host path, merge additively if the file exists (marked block), or create a minimal one. Template at `templates/global-agentsmd-template.md`.

### S3 — Generate Project AGENTS.md + Inject Brain Binding

Follow `project-agentsmd.md` fully (includes context-source detection). Template at `templates/project-agentsmd-template.md`.

1. Inject exactly one managed binding block:
   `<!-- BEGIN: agents-work-protocol:brain v2 -->` … `<!-- END: agents-work-protocol:brain v2 -->`.
   The block points to `.agents/skills/agents_work_protocol_skill/AGENTS.md` (relative path through the enrollment junction). `enroll.ps1` does this automatically.
2. Project-owned content goes OUTSIDE the binding block: snapshot, context sources, conventions, lessons, workstyle, plans index. Never wrap it in the managed markers.
3. Existing `<!-- BEGIN: project-memory -->` blocks are project-owned: leave them intact and never edit inside them during enrollment or sync.
4. If an unrefined `<!-- BEGIN: agents-work-protocol -->` block exists, treat its content as project-owned too. Migrate the markers to `project-memory` only with explicit user consent; never delete the content.
5. Context sources: scan the repo for `*.md` (any location, excluding build/secret paths) and list each as a one-line "read when" entry. Do not generate project documentation — a separate docs skill owns that.
6. Path audit: flag `file:///C:/...`, `C:\Users\...`, and other machine-specific absolute paths. Replace broken links with repo-relative paths after user consent.

### S4 — Verify & Report

Checklist:

- [ ] Global file requested? If yes: correct host path, no pre-existing content removed. If no: intentionally skipped; project binding present.
- [ ] Project `AGENTS.md` at repo root; exactly one `:brain v2` binding block.
- [ ] Binding path resolves through `.agents/skills/agents_work_protocol_skill/AGENTS.md`.
- [ ] Project-owned content is outside the managed block and byte-identical to before injection.
- [ ] Context-source lines one line each; no broken links or `file:///C:/...` paths.
- [ ] Managed binding block visibly marked; `project-memory` blocks treated as project-owned.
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
