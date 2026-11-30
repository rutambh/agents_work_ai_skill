# Track 2: References and templates — v2.1 consistency

**Status:** `[x]`

## Phase 1: Planning and workflow

- [x] Task 1.1 — Rewrite `reference/planning.md` for `PLAN.md` + `TRACK-N`,
  statuses `[ ] [~] [x] [!] [-]`, mini plans, Context Proof, assumptions,
  risk/rollback, Resume Here, archive policy.
- [x] Task 1.2 — Rewrite `reference/workflow.md`: S0–S4, new project path,
  T0–T4, risk, relevant-docs rule, approval record, session checklists.
- [x] Task 1.3 — Fix and rewrite `reference/build-loop.md`: literal `\n\n`,
  chain building, think-first, stop triggers, scope gate, evidence, review list.

## Phase 2: Project and safety specs

- [x] Task 2.1 — Update `reference/project-agentsmd.md`: install/update module,
  binding block, Context Sources, Commands, Traps, host mirrors, Plans Index.
- [x] Task 2.2 — Update `reference/global-agentsmd.md` and template: new marker,
  current rules, mini plan, secrets/additive rules, deprecation note.
- [x] Task 2.3 — Update `reference/hygiene.md`: marker names, `.gitignore`
  install exception, human-only scope, git safety, backup/update safety.
- [x] Task 2.4 — Update `reference/memory.md`, `reference/project-structure.md`,
  `reference/ui-standards.md` for the new plan format and close-out rules.

## Phase 3: Templates

- [x] Task 3.1 — Rename `templates/plan-index.md` → `templates/plan.md` and
  rewrite as `PLAN.md`.
- [x] Task 3.2 — Rename `templates/plan-phase.md` → `templates/track.md` and
  rewrite as `TRACK-N_name.md`.
- [x] Task 3.3 — Rewrite `templates/project-agentsmd-template.md` and
  `templates/global-agentsmd-template.md`.

## Verification

- [x] Validator dead-reference scan → no `[/]`, `phase-01`, `plan-index.md`, or
  `plan-phase.md` in runtime docs (2026-11-28)
- [x] `templates/plan.md` and `templates/track.md` use the fixed status set and
  Option A filenames (2026-11-28)
- [x] `reference/planning.md` is the only canonical source for plan structure;
  other files link to it (2026-11-28)
- [x] Markers consistent: `:brain v2` for projects, `:global v2` for global;
  validator marker counts pass (2026-11-28)
- [x] Legacy `PLAN.md`-only folders accepted by `planning.md` and
  `commands/doctor.md` (2026-11-28)
- [x] Resumption procedure includes a no-Plans-Index fallback (newest
  `plans/*/PLAN.md`) (2026-11-28)

## Notes & Blockers

- Old `plans/*` folders remain valid; no conversion.
- `reference/Skills_Audit.md` moved to `docs/Skills_Audit.md` in Track 3.
