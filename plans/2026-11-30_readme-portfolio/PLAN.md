# Plan: Portfolio-grade README

**Status:** `[x]`
**Risk:** Low — documentation only; no runtime code or data.
**Created:** 2026-11-30 · **Last worked:** 2026-11-30
**Approved by user:** 2026-11-30 — "Fully update readme file because this will be my like portfolio so our working, chain devleopment, understanding, commands all things with how to instal anda update"

## Problem Statement

The current README explains the product and lists commands, but it does not yet
present the full system: the working method, chain development, the planning
model, the evidence loop, the install/update lifecycle, and the design decisions
behind them. It needs to work as both project documentation and a portfolio
piece.

## Goals / Non-Goals

- Goal: rewrite `README.md` as the complete public guide.
- Goal: explain chain development with a concrete example.
- Goal: document every command, install, update, health check, and uninstall.
- Goal: show the engineering thinking behind the protocol.
- Goal: keep every claim accurate; distinguish the protocol from automation.
- Non-goal: code changes, history rewrite, or version bump.
- Non-goal: inventing features or personal history.

## Context Proof

- Docs read: `AGENTS.md`, `SKILL.md`, `INDEX.md`, `README.md`,
  `CHANGELOG.md`, `VERSION`, `commands/INDEX.md`, all command specs,
  `reference/workflow.md`, `reference/planning.md`, `reference/build-loop.md`,
  `docs/ONBOARDING.md`, `docs/Skills_Audit.md`, `templates/plan.md`,
  `templates/track.md`, `scripts/validate.ps1`, and `examples/INDEX.md`.
- Docs skipped: none relevant.
- Code chain scanned: command specs, validator checks, manifest, and the
  install/update modules in `SKILL.md`.

## Assumptions

- Version remains 2.2.0.
- Commands remain `agentswork_`-prefixed.
- Chain development is a protocol, not an automated analyzer.
- `README.md` is human-facing and is not copied into installed projects.

## Impact Map

| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | N/A | No data model | — |
| api/logic | N/A | No runtime logic | — |
| state | N/A | No application state | — |
| ui | `README.md` | Full rewrite for public and portfolio use | 1 |
| tests | `scripts/validate.ps1` | Re-run link, version, and secret checks | 1 |
| configs/env | `VERSION` | Keep 2.2.0; no bump | — |
| docs | `README.md` | Explain workflow, chain, commands, install/update | 1 |

## Tracks

| Track | File | Scope | Status |
|---|---|---|---|
| 1 | `TRACK-1_readme.md` | Rewrite and verify the README | `[x]` |

## Decisions Log

- 2026-11-30 — Keep the human-only header comment. — agents should read
  `SKILL.md`, not the human README.
- 2026-11-30 — Document the chain as a protocol, not an automated checker. —
  accuracy; the validator checks the package, not a user's project.
- 2026-11-30 — Use prefixed command names only. — current 2.2.0 behavior.

## Open Questions

- None blocking.

## Risks / Rollback

- Risk: README becomes too long. Mitigation: table of contents and scannable
  sections.
- Risk: claims drift from behavior. Mitigation: verify against `SKILL.md`,
  `commands/INDEX.md`, and the validator.
- Rollback: `git restore README.md`.

## Outcome

- `README.md` rewritten as a complete public and portfolio guide.
- Covers the working model, chain development, commands, a session walkthrough,
  plans and memory, installation, updating, health checks, uninstall,
  repository structure, quality, security, design decisions, compatibility,
  roadmap, and FAQ.
- Validator: 39 runtime files, 0 failures, 0 warnings (2026-11-30).
- All 13 local README links resolve; all table-of-contents anchors match a
  heading (2026-11-30).
- README version `(v2.2.0)` matches `VERSION` (2026-11-30).
- Commands table: 12 prefixed commands and 2 prefixed aliases (2026-11-30).
- No secrets or personal project names in the README (2026-11-30).

## Resume Here

- Done. No blockers.
- The README is intentionally detailed; the table of contents keeps it
  scannable.
