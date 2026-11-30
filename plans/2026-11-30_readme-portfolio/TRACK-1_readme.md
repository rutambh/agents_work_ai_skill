# Track 1: README rewrite

**Status:** `[x]`

## Phase 1: Write the guide

- [x] Task 1.1 — Replace `README.md` with the portfolio-grade guide.
- [x] Task 1.2 — Explain the working model, chain development, commands,
  install, update, health check, and uninstall.
- [x] Task 1.3 — Add the design decisions, compatibility, roadmap, and FAQ.

## Phase 2: Verify

- [x] Task 2.1 — Check every command name and alias against
  `commands/INDEX.md`.
- [x] Task 2.2 — Check local links and the `(v2.2.0)` version string.
- [x] Task 2.3 — Run `scripts/validate.ps1` and a final public-file scan.

## Verification

- [x] `scripts/validate.ps1` → OK, 39 runtime files, 0 failures, 0 warnings
  (2026-11-30).
- [x] README version `(v2.2.0)` matches `VERSION` (2026-11-30).
- [x] All 13 local README links resolve (2026-11-30).
- [x] All table-of-contents anchors match a heading (2026-11-30).
- [x] Commands table lists 12 prefixed commands and 2 prefixed aliases
  (2026-11-30).
- [x] No secrets or personal project names in the README (2026-11-30).
- [x] Claims checked against `SKILL.md`, `commands/INDEX.md`, and the validator
  (2026-11-30).

## Notes & Blockers

- The README is 767 lines. The table of contents and short sections keep it
  scannable.
- `README.md` is not part of `MANIFEST.sha256`; no manifest rewrite is needed.
- Chain development is documented as a protocol, not an automated analyzer.
