# Changelog

All notable changes to `agents-work-protocol` are documented in this file.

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
