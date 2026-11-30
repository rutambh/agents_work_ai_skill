# Track 1: Contract and entry — v2.1 consistency

**Status:** `[x]`

## Phase 1: Central contract

- [x] Task 1.1 — Rewrite `AGENTS.md`: version, read order, 13 non-negotiables,
  workflow, binding contract, hygiene, reference map.
- [x] Task 1.2 — Add risk level, stop triggers, approval record, Context Proof,
  scope-creep gate, verification evidence, and session start/end rules.

## Phase 2: Skill entry

- [x] Task 2.1 — Rewrite `SKILL.md`: frontmatter 2.1.0, overview, canonical
  hard-rules reference, reference map, token discipline.
- [x] Task 2.2 — Replace `/planandbuild` and `/contextgatherandbuild` with the
  command table; keep both as legacy aliases.
- [x] Task 2.3 — Rewrite install/update module: copy `LICENSE`, exclude
  human-only files, backup + diff + manifest, no `enroll.ps1`/`sync.ps1`.

## Phase 3: Index and version

- [x] Task 3.1 — Update `INDEX.md`: plan/track templates, commands, examples,
  audit location.
- [x] Task 3.2 — Set `VERSION` and `CHANGELOG.md` to 2.1.0.

## Verification

- [x] `(Get-Content AGENTS.md).Count` → 138 lines; `SKILL.md` → 150 lines
  (validator cap 150) (2026-11-28)
- [x] `scripts/validate.ps1` → 39 runtime files, 0 failures, 0 warnings
  (2026-11-28)
- [x] Version check → `VERSION`, `SKILL.md`, `AGENTS.md`, `README.md`,
  `CHANGELOG.md` all report 2.1.0 (2026-11-28)
- [x] Dead-reference grep → no `[/]`, `enroll.ps1`, `sync.ps1`, `plan-index.md`,
  `plan-phase.md`, or `phase-01` outside `CHANGELOG.md` (historical) and `plans/`
  (plan records) (2026-11-28)
- [x] Command table in `SKILL.md` matches `commands/INDEX.md` (2026-11-28)

## Notes & Blockers

- Canonical plan format is Option A: `PLAN.md` + `TRACK-N`.
- An existing plan in the external test project confirms the format works.
