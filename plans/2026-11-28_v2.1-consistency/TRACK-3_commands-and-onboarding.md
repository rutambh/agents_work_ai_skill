# Track 3: Commands and onboarding — v2.1 consistency

**Status:** `[x]`

## Phase 1: Commands

- [x] Task 1.1 — Add `commands/INDEX.md` and command specs: `/plan`, `/build`,
  `/fix`, `/resume`, `/verify`, `/review`, `/close`, `/doctor`, `/update`,
  `/remember`, `/handoff`, `/help`.
- [x] Task 1.2 — Keep `/planandbuild` and `/contextgatherandbuild` as aliases.

## Phase 2: Human docs

- [x] Task 2.1 — Rewrite `docs/ONBOARDING.md` for the AI copy install: no
  junctions, symlinks, or `enroll.ps1`; include binding block, `.gitignore`
  policy, update, doctor, path policy.
- [x] Task 2.2 — Rewrite `README.md` for v2.1: Option A plans, command table,
  context rule, safe update, host matrix, LICENSE.
- [x] Task 2.3 — Move `reference/Skills_Audit.md` to `docs/Skills_Audit.md` and
  update it for v2.1.

## Verification

- [x] `scripts/validate.ps1` command coverage → every `commands/*.md` spec is
  listed in `commands/INDEX.md` (2026-11-28)
- [x] Dead-reference grep → no `enroll.ps1` or `sync.ps1` in `README.md` or
  `docs/ONBOARDING.md` (2026-11-28)
- [x] `INDEX.md` lists `templates/plan.md`, `templates/track.md`,
  `commands/INDEX.md`, `examples/INDEX.md`, and `docs/Skills_Audit.md`
  (2026-11-28)
- [x] Every command spec has purpose, use-when, steps, output, and stop
  conditions (2026-11-28)
- [x] `/resume` includes the no-Plans-Index fallback (2026-11-28)
- [x] All local markdown links resolve (2026-11-28)

## Notes & Blockers

- Command specs are portable; hosts with slash commands can map them, others use
  trigger phrases.
- Do not add host-specific command files to the runtime copy.
