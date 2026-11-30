# Track 4: Validation and install — v2.1 consistency

**Status:** `[x]`

## Phase 1: Validator and manifest

- [x] Task 1.1 — Add `scripts/validate.ps1`: version sync, status vocabulary,
  dead script names, absolute paths, marker counts, template/command index,
  link checks, and optional `MANIFEST.sha256` generation.
- [x] Task 1.2 — Generate `MANIFEST.sha256` for runtime files.

## Phase 2: Install state

- [x] Task 2.1 — Reconcile `projects/installed.json` with
  `projects/registry.json`; keep `registry.json` as legacy.
- [x] Task 2.2 - Verify the external test project install path, version,
  binding block, and plan compatibility without modifying the project.

## Phase 3: Final verification

- [x] Task 3.1 — Run the validator; fix all failures.
- [x] Task 3.2 — Grep for `[/]`, `enroll.ps1`, `sync.ps1`, `plan-index.md`,
  `plan-phase.md`, `phase-01`, file URIs, and home-directory paths.
- [x] Task 3.3 — Update plan statuses, Plans Index, and close-out report.

## Verification

- [x] `scripts/validate.ps1 -WriteManifest` → wrote `MANIFEST.sha256` with 39
  runtime files (2026-11-28)
- [x] `scripts/validate.ps1` → 39 runtime files checked; 0 failures, 0 warnings
  (2026-11-28)
- [x] Dead-reference grep → matches only in `CHANGELOG.md` (historical record)
  and `plans/` (plan records) (2026-11-28)
- [x] `projects/installed.json` → 11 entries: 9 junction installs at 2.1.0,
  one external copy at 2.0.0, one missing install (2026-11-28)
- [x] External project read-only check → skill folder present, `VERSION` 2.0.0,
  one `:brain v2` binding block, plans compatible (one `PLAN.md`-only legacy
  plan) (2026-11-28)
- [x] All local markdown links resolve (2026-11-28)
- [x] `.gitattributes` → `* text=auto eol=lf`; `LICENSE` and runtime docs
  verified LF (2026-11-28)
- [x] Plan statuses and `Resume Here` current (2026-11-28)

## Notes & Blockers

- Validator is a maintainer tool; `scripts/` is not copied into projects.
- Manifest hashes assume LF; `.gitattributes` prevents CRLF checkouts from
  breaking local-edit detection.
- The external test project was not modified; it still needs the update command
  to reach 2.1.0.
- Nine junction projects still carry the old `enroll.ps1` line in their project
  `AGENTS.md` binding block; each needs `/update` to refresh the managed block.
- One missing install has no skill folder and no `AGENTS.md`; left untouched.
