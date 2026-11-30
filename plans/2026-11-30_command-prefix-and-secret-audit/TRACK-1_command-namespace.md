# Track 1: Command namespace — v2.2.0

**Status:** `[x]`

## Phase 1: Rename command specs

- [x] Task 1.1 — Rename `commands/*.md` specs to `commands/agentswork_*.md` and
  update each title and cross-reference.
- [x] Task 1.2 — Update `commands/INDEX.md` with the prefixed table and remove
  the old unprefixed aliases.

## Phase 2: Update references and version

- [x] Task 2.1 — Update `SKILL.md`, `README.md`, `INDEX.md`, and
  `docs/Skills_Audit.md` command tables and references.
- [x] Task 2.2 — Bump `VERSION`, `AGENTS.md`, `SKILL.md`, `README.md`, and
  `CHANGELOG.md` to 2.2.0 with a breaking-change note.

## Phase 3: Enforce and verify

- [x] Task 3.1 — Add a `scripts/validate.ps1` check that every command file is
  named `agentswork_*` and every command is listed in `commands/INDEX.md`.
- [x] Task 3.2 — Run the validator, link check, and a grep for unprefixed slash
  command names in runtime docs.

## Verification

- [x] `commands/agentswork_*.md` exist; no unprefixed command spec remains.
- [x] `commands/INDEX.md` lists every prefixed command and the prefixed legacy
  aliases `/agentswork_planandbuild` and `/agentswork_contextgatherandbuild`.
- [x] `SKILL.md`, `README.md`, `INDEX.md`, and `docs/Skills_Audit.md` show the
  prefixed names.
- [x] `scripts/validate.ps1` → OK, 39 runtime files, 0 failures, 0 warnings
  (2026-11-30).
- [x] No actual unprefixed slash command remains in runtime docs; historical
  changelog entries and plan records keep the old names as records
  (2026-11-30).

## Notes & Blockers

- Old unprefixed aliases `/planandbuild` and `/contextgatherandbuild` are
  removed; their prefixed forms remain as `/agentswork_planandbuild` and
  `/agentswork_contextgatherandbuild`. Natural-language trigger phrases remain.
- Historical plans keep the old names as records; they are not active commands.
