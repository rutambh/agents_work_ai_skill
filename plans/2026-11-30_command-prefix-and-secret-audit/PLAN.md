# Plan: Namespaced commands and public-repo secret audit

**Status:** `[x]`
**Risk:** Medium — command names change and public docs are edited; no application code.
**Created:** 2026-11-30 · **Last worked:** 2026-11-30
**Approved by user:** 2026-11-30 — "can you write agentswork_ before each command it doesnt get overlap on other skils / also check whole thing that, it doesnt exposing any of my secrets because this repo is github live public"

## Problem Statement

Two issues block a safe public release:

1. Generic slash commands such as `/plan` and `/build` can collide with commands
   from other skills installed in the same host. Every command needs the
   `agentswork_` namespace.
2. This repository is public on GitHub. It needs a full secret and privacy scan
   of the working tree and git history, plus removal of personal project names
   from public-facing files.

## Goals / Non-Goals

- Goal: rename every command to `/agentswork_<name>`.
- Goal: update every reference, table, spec, and validator check.
- Goal: bump the skill to 2.2.0 and document the breaking rename.
- Goal: scan the working tree and git history for secrets, credentials, keys,
  tokens, absolute home paths, emails, and personal project names.
- Goal: sanitize public-facing files without rewriting history.
- Non-goal: rewriting git history. If a real secret is found in history, report
  it and recommend rotation; history rewrite needs separate consent.
- Non-goal: changing application code or deleting legacy plans.

## Context Proof

- Docs read: `AGENTS.md`, `SKILL.md`, `INDEX.md`, `README.md`, `CHANGELOG.md`,
  `VERSION`, all `commands/*`, all `reference/*`, all `templates/*`,
  `docs/ONBOARDING.md`, `docs/Skills_Audit.md`, `.gitignore`,
  `.gitattributes`, `scripts/validate.ps1`, and the v2.1 plan records.
- Docs skipped: none relevant.
- Code chain scanned: command specs, validator, legacy scripts, install registry
  (ignored), and git history.
- Secret scan result: no secret patterns in the working tree or git history.
- Privacy scan result: the public working tree is clean; one old project name
  and public author emails remain in historical commits only. `projects/` is
  gitignored and not tracked.

## Assumptions

- `agentswork_` is the permanent namespace for every command.
- Old unprefixed slash-command names are removed; the legacy aliases keep the
  `agentswork_` prefix. Natural-language trigger phrases remain available.
- `projects/` stays local-only; confirm it remains ignored and untracked.
- No secret was found, so no credential rotation is required from this audit.
- Sanitizing plan records and the legacy example is acceptable because it removes
  personal project names from a public repo.

## Impact Map

| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | N/A | No data model | — |
| api/logic | N/A | No runtime logic | — |
| state | `commands/` | Rename command files, update titles and cross-references | 1 |
| ui | `README.md`, `INDEX.md`, `SKILL.md`, `docs/*` | Update command tables and references | 1 |
| tests | `scripts/validate.ps1` | Enforce the `agentswork_` prefix | 1 |
| configs/env | `VERSION`, `AGENTS.md`, `SKILL.md`, `README.md`, `CHANGELOG.md` | Bump to 2.2.0 | 1 |
| docs | `docs/Skills_Audit.md`, plan records, legacy script example | Update and sanitize | 1, 2 |
| security | working tree and git history | Secret and privacy audit | 2 |

## Tracks

| Track | File | Scope | Status |
|---|---|---|---|
| 1 | `TRACK-1_command-namespace.md` | Rename commands, update docs, validator, version | `[x]` |
| 2 | `TRACK-2_secret-and-privacy-audit.md` | Scan, sanitize, report | `[x]` |

## Decisions Log

- 2026-11-30 — Namespace is `agentswork_`, applied to every command and every
  command filename. — user request; prevents collisions with other skills.
- 2026-11-30 — Old unprefixed slash commands and aliases are removed; the
  aliases are kept under the new prefix. — prefixed names cannot collide.
- 2026-11-30 — No git-history rewrite unless a real secret is found. — history
  rewrite is destructive and needs separate consent.
- 2026-11-30 — Personal project names in public files are replaced with generic
  examples. — privacy, not a secret leak.
- 2026-11-30 — Historical project-name and author-email exposure is documented,
  not rewritten. — no credential is involved; force-push needs owner consent.

## Open Questions

- None blocking. Optional: rewrite history to purge the old project name and
  commit emails. This needs explicit owner approval plus force-push.

## Risks / Rollback

- Risk: users with old command habits get a missing command. Mitigation: the
  command table shows the new names; the old names are documented as removed.
- Risk: sanitizing plan records makes them less specific. Mitigation: keep the
  technical evidence and replace only project names.
- Rollback: `git restore` the command folder and version files; no data changes.

## Outcome

- Commands: 12 specs renamed to `commands/agentswork_*.md`; every table,
  reference, and validator check updated; old unprefixed names removed and the
  legacy aliases renamed to `/agentswork_planandbuild` and
  `/agentswork_contextgatherandbuild`.
- Version: 2.2.0; `MANIFEST.sha256` regenerated with 39 runtime files.
- Validator: `scripts/validate.ps1` → OK, 39 runtime files, 0 failures,
  0 warnings (2026-11-30).
- Secret scan: working tree and full git history → no private keys, cloud
  tokens, API keys, JWTs, connection strings, or credential filenames
  (2026-11-30).
- Privacy: public working tree has no personal project names or emails and no
  real user paths; only generic placeholders and path-detection patterns
  remain. `projects/` is ignored and absent from history (2026-11-30).
- Residual: git history still contains one old project-name example and the
  author's public commit emails. Neither is a credential. No history rewrite
  was performed.
- Follow-ups: run `/agentswork_update` in enrolled projects and the external
  2.0.0 install to refresh their binding blocks.

## Resume Here

- Done. No blockers.
- If the owner wants the historical project name and commit emails removed,
  rewrite history with `git filter-repo` and force-push only after explicit
  approval.
