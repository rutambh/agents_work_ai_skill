# Changelog

All notable changes to `agents-work-protocol` are documented in this file.

## [2.2.0] - 2026-11-30

### Changed
- **Namespaced commands**: every slash command now uses the `agentswork_`
  prefix (`/agentswork_plan`, `/agentswork_build`, `/agentswork_fix`,
  `/agentswork_resume`, `/agentswork_verify`, `/agentswork_review`,
  `/agentswork_close`, `/agentswork_doctor`, `/agentswork_update`,
  `/agentswork_remember`, `/agentswork_handoff`, `/agentswork_help`) so they do
  not collide with commands from other skills.
- **Breaking**: the old unprefixed names (`/plan`, `/build`, `/fix`, `/resume`,
  `/verify`, `/review`, `/close`, `/doctor`, `/update`, `/remember`, `/handoff`,
  `/help`) are removed. The legacy aliases are renamed to
  `/agentswork_planandbuild` and `/agentswork_contextgatherandbuild`.
  Natural-language trigger phrases still work.
- Command specs renamed to `commands/agentswork_*.md`; the validator now enforces
  the prefix.

### Security
- Full secret audit of the working tree and git history: no private keys,
  cloud tokens, API keys, JWTs, connection strings, or credential files found.
- Working tree sanitized: personal project names removed from public plan
  records and the legacy script example; `projects/` stays gitignored and
  untracked.
- Git history still contains one old project-name example and the author's
  public commit emails. Neither is a credential. Removing them needs a history
  rewrite and force-push, so it was not done without owner consent.

## [2.1.0] - 2026-11-28

### Added
- **Risk levels and stop triggers**: SMALL/BIG now pairs with LOW/MEDIUM/HIGH
  risk; the agent stops before destructive data changes, auth/payments changes,
  new dependencies, CI/secrets edits, scope creep, two failed verification
  attempts, or three no-new-info rounds.
- **Plan safety fields**: approval record, Context Proof (docs read/skipped,
  code chain scanned), assumptions, rollback notes, verification evidence, and a
  Resume Here block.
- **Small-task mini plan**: one track, one phase, 1–3 tasks, same format as big
  plans.
- **Portable commands**: `/plan`, `/build`, `/fix`, `/resume`, `/verify`,
  `/review`, `/close`, `/doctor`, `/update`, `/remember`, `/handoff`, `/help`.
  Legacy `/planandbuild` and `/contextgatherandbuild` remain as aliases.
- **Worked examples**: one mini plan and one multi-track plan.
- **Validator and manifest**: `scripts/validate.ps1` checks version sync, status
  vocabulary, dead references, absolute paths, markers, and index coverage;
  `MANIFEST.sha256` supports safe updates.
- **Safe update module**: backup, diff, local-modification detection, and
  changelog summary before overwriting an installed skill.
- **Doctor check**: verifies skill folder, version, binding block, project
  AGENTS.md sections, and plan health.
- **Host matrix**: guidance for `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, and other
  host project files.
- **LICENSE in runtime copy**: MIT notice now ships with installed skills.

### Changed
- **Canonical plan format is `PLAN.md` + `TRACK-N_name.md`** with statuses
  `[ ] [~] [x] [!] [-]`. The `INDEX.md` + `phase-01` model was removed.
- **Context rule**: read the project `AGENTS.md`, the MD docs relevant to the
  task, and the code chain; record what was read. "Read every MD file" is no
  longer required.
- **Install is AI-driven copy**: no junctions, `enroll.ps1`, or `sync.ps1`.
  `.agents/skills/` remains gitignored, with a reinstall instruction in the
  binding block.
- **Versioning**: `VERSION`, `SKILL.md`, `AGENTS.md`, and `README.md` now report
  2.1.0; `brain v2` is the binding schema, not the release number.
- **Human-only scope**: the skill repo's `README.md`, `docs/`, `projects/`, and
  `scripts/` are operator files; an enrolled project's `docs/` is context.

### Fixed
- Removed the second plan schema, `[/]` status variant, and missing `[-]` state.
- Removed dead `enroll.ps1`, `sync.ps1`, `audit.ps1`, and `status.ps1` references
  from runtime docs.
- Fixed the literal `\n\n` heading in `reference/build-loop.md`.
- Rewrote `docs/ONBOARDING.md` for the copy-based install; removed junctions,
  symlinks, PowerShell setup, and machine-specific absolute paths.
- Moved the human-only audit from `reference/` to `docs/`.
- Added `templates/plan.md`, `templates/track.md`, and `commands/` to `INDEX.md`.
- Reconciled `projects/installed.json` with the legacy project registry.

### Removed
- `templates/plan-index.md` and `templates/plan-phase.md` (replaced by
  `templates/plan.md` and `templates/track.md`).
- `reference/Skills_Audit.md` (moved to `docs/Skills_Audit.md`).

## [2.0.0] - 2026-11-28

### Added
- **Direct Copy-Based Installation (No Junctions)**: AI agents can now directly install the skill into any project (`.agents/skills/agents_work_protocol_skill/`) or as a standalone global skill without Windows junctions or PowerShell scripts.
- **Gitignored Installed Projects Registry (`projects/installed.json`)**: Automatically tracks all installed project directories and standalone skill locations so updates can be applied across all installations after a `git pull`.
- **Versioned Update Module**: Added `VERSION` and `CHANGELOG.md` tracking. Updating compares installed vs. repo `VERSION`, refreshes only managed skill files and the `AGENTS.md` binding block (preserving `plans/` and project-owned content), and summarizes what changed.
- **`/planandbuild` Command**: Reads context and project MDs, then generates phase-wise `.md` files broken into small tasks, a task-status index file for resume-anywhere continuity, and explicit file-impact chains (planning only; no code edits).
- **`/contextgatherandbuild` Command**: Reads context and project MDs, gathers context, triages (SMALL vs. BIG), plans, and executes the chain-aware build loop.
- **Templates**: Added `templates/plan-phase.md` and `templates/plan-index.md` for `/planandbuild`.

### Changed
- Updated `SKILL.md` to version `2.0.0` with explicit `/planandbuild`, `/contextgatherandbuild`, Install Module, and Update Module workflows.
- Archived legacy `enroll.ps1` and `sync.ps1` to `scripts/legacy/` in favor of AI-driven installation and updates.
