# Plan: v2.1 consistency and safety release

**Status:** `[x]`
**Risk:** Medium — skill behavior and docs change; no application code.
**Created:** 2026-11-28 · **Last worked:** 2026-11-28
**Approved by user:** 2026-11-28 — "Go ahead ... Option A ... mini plan ... Yes"

## Problem Statement

v2.0.0 added a second plan format, a new install path, and new commands, but
left the v1 docs in place. The skill contradicted itself: `PLAN.md`/`TRACK-N`
vs `INDEX.md`/`phase-01`, `[~]` vs `[/]`, `enroll.ps1` vs AI copy install,
"read all docs" vs "never read docs", small-task plan vs no plan, and
".gitignore edit" vs "never touch .gitignore". An AI could not follow it
reliably.

## Goals / Non-Goals

- Goal: one canonical plan format (`PLAN.md` + `TRACK-N`) and one status set.
- Goal: relevant-docs context rule with a written Context Proof.
- Goal: small-task mini plan (one track, one phase, 1–3 tasks).
- Goal: risk level, stop triggers, approval record, verification evidence,
  assumptions, scope-creep gate, and rollback notes.
- Goal: safe update (backup, diff, manifest), doctor check, host matrix, LICENSE.
- Goal: portable command specs for planning, building, fixing, resuming,
  verifying, reviewing, closing, updating, and health checks.
- Non-goal: migration guide for old plans; old `PLAN.md`/`TRACK-N` plans remain valid.
- Non-goal: application code changes.
- Non-goal: paid tools or services.

## Context Proof

- Docs read: `AGENTS.md`, `SKILL.md`, `INDEX.md`, `README.md`, `CHANGELOG.md`,
  `VERSION`, all `reference/*.md`, all `templates/*.md`, `docs/ONBOARDING.md`,
  `.gitignore`, `projects/installed.json`, `projects/registry.json`.
- Docs skipped: none relevant.
- Code chain scanned: repo tree, git log/status, and an external test project
  (`AGENTS.md`, `plans/`, `docs/INDEX.md`, installed skill `VERSION`).
- Note: this repo is docs-as-product; current file contents are the truth.

## Assumptions

- [x] User chose Option A, mini plans for small tasks, no migration guide, and a
  one-time reconciliation of `installed.json`.
- [x] Existing projects with `PLAN.md`/`TRACK-N` plans remain compatible.
- [x] Host command support varies; command specs are portable, not host-specific.
- [x] MIT `LICENSE` must ship with runtime copies.

## Impact Map

| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | N/A | No data model | — |
| api/logic | N/A | No runtime logic | — |
| state | `plans/`, `projects/installed.json` | New plan format; reconcile installs | 1, 4 |
| ui | `README.md`, `docs/ONBOARDING.md` | User-facing docs | 3 |
| tests | `scripts/validate.ps1` | New consistency validator | 4 |
| configs/env | `VERSION`, `SKILL.md` frontmatter, `AGENTS.md` version, `MANIFEST.sha256`, `.gitattributes` | Version and line-ending sync | 1, 4 |
| docs | `AGENTS.md`, `SKILL.md`, `INDEX.md`, `reference/*`, `templates/*`, `commands/*`, `README.md`, `CHANGELOG.md`, `docs/*` | Full consistency rewrite | 1–3 |

## Tracks

| Track | File | Scope | Status |
|---|---|---|---|
| 1 | `TRACK-1_contract-and-entry.md` | `AGENTS.md`, `SKILL.md`, `INDEX.md`, version | `[x]` |
| 2 | `TRACK-2_references-and-templates.md` | `reference/*`, `templates/*` | `[x]` |
| 3 | `TRACK-3_commands-and-onboarding.md` | `commands/*`, `README.md`, `docs/ONBOARDING.md`, audit | `[x]` |
| 4 | `TRACK-4_validation-and-install.md` | validator, manifest, `installed.json`, final verification | `[x]` |

## Decisions Log

- 2026-11-28 — Canonical plan format: `plans/YYYY-MM-DD_slug/PLAN.md` +
  `TRACK-N_name.md`; statuses `[ ] [~] [x] [!] [-]`. — user chose Option A.
- 2026-11-28 — Small tasks use a mini plan: one track, one phase, 1–3 tasks.
  — user choice.
- 2026-11-28 — No migration guide; old plan folders remain valid for resume.
  — user choice.
- 2026-11-28 — Reconcile `installed.json`/`registry.json` as a one-time data
  fix. — user choice.
- 2026-11-28 — Context rule: read project `AGENTS.md` + relevant MD docs + code
  chain; record Context Proof. — user clarified intent.
- 2026-11-28 — Keep AI-driven copy install; no `enroll.ps1`/`sync.ps1`. Add
  backup, diff, and manifest to update.
- 2026-11-28 — Validator excludes `CHANGELOG.md` from dead-reference checks —
  historical release notes legitimately name removed files.
- 2026-11-28 — A `PLAN.md`-only folder is a valid legacy/mini plan; doctor warns
  instead of failing. — keeps existing projects compatible without migration.
- 2026-11-28 — Manifest hashes assume LF; `.gitattributes` enforces LF on every
  platform — prevents CRLF checkouts from breaking safe-update detection.

## Open Questions

- None blocking. Small-task mini plan confirmed.

## Risks / Rollback

- Risk: doc edits may break links or installed copies. Rollback: git history;
  the update module backs up the old skill folder before overwrite.
- Risk: existing projects use both folder naming patterns. Resumption accepts
  `YYYY-MM-DD*`; no conversion.

## Close-out

- Files changed: central contract and skill entry (`AGENTS.md`, `SKILL.md`,
  `INDEX.md`, `VERSION`, `CHANGELOG.md`); all `reference/*` and `templates/*`;
  new `commands/*` and `examples/*`; human docs (`README.md`,
  `docs/ONBOARDING.md`, `docs/Skills_Audit.md`); maintainer tooling
  (`scripts/validate.ps1`, `MANIFEST.sha256`, `.gitattributes`); install registry.
- Verification: `scripts/validate.ps1` → 39 runtime files, 0 failures, 0
  warnings; all local markdown links resolve; version 2.1.0 in all five
  version-bearing files; dead references remain only in historical records.
- Follow-ups: run the update command in the nine junction projects and in the
  external test project to refresh binding blocks and reach 2.1.0; one missing
  install was left untouched.
- Lesson: keep the validator's historical-record exclusion explicit, otherwise
  a changelog that honestly names removed files fails its own consistency check.

## Resume Here

- Last action: all tracks complete; validator and manifest pass.
- Next action: none for v2.1.0. Optional follow-up: update installed projects.
- Blockers: none.
