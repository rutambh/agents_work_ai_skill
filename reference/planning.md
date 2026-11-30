# Planning System — the plans/ folder

## Purpose

Work must survive interruption, context loss, and AI handoff. The plans folder is
durable state: any AI opens it cold and knows what was decided, what is done, and
what comes next. **No plan file → no work.**

## Canonical Structure

```
plans/
  2026-11-28_fix-login/
    PLAN.md                  # master index — read first
    TRACK-1_fix.md           # one file per work stream
```

Folder name: `YYYY-MM-DD_slug`. Existing folders with another separator
(`2026-10-29-ci-storage`) remain valid for resume; do not convert them.
A folder with only `PLAN.md` is a valid legacy/mini plan: resume from it, and add
a `TRACK-N` file when new multi-step work starts. Collision → suffix `-2`.
Monorepo: `plans/` at the target package root; cross-package work at the repo root.

## PLAN.md Anatomy

```markdown
# Plan: <task title>

**Status:** Pending | In Progress | Done | Blocked | Dropped
**Risk:** Low | Medium | High
**Created:** YYYY-MM-DD · **Last worked:** YYYY-MM-DD
**Approved by user:** YYYY-MM-DD — "<quote>" | Pending

## Problem Statement
<what and why, user's words where possible>

## Goals / Non-Goals
- Goal: …
- Non-goal: …

## Context Proof
- Docs read: <paths + one line each>
- Docs skipped: <path — why it was not relevant>
- Code chain scanned: <entry points, callers, tests, configs>

## Assumptions
- [ ] <what we believe> — verify by <check>

## Impact Map
| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | … | … | 1 |
| api/logic | … | … | 2 |
| state | … | N/A — reason | — |
| ui | … | … | — |
| tests | … | … | — |
| configs/env | … | … | — |
| docs | … | … | — |

## Tracks
| Track | File | Scope | Status |
|---|---|---|---|
| 1 | TRACK-1_fix.md | … | [ ] |

## Decisions Log
- YYYY-MM-DD — <decision> — <because>

## Open Questions
- [ ] <question> — asked <date>, awaiting user

## Risks / Rollback
- Risk: <what could go wrong>
- Rollback: <how to undo or recover>

## Resume Here
- Last action: …
- Next action: …
- Blockers: none | …
```

Every area row exists even when N/A — it proves the area was checked. Context
Proof is mandatory. Approval is mandatory before build. Medium/high risk needs a
rollback note.

## TRACK-N Anatomy

```markdown
# Track N: <name> — <task title>
**Status:** Pending | In Progress | Done | Blocked | Dropped

## Phase 1: <phase name>
- [ ] Task 1.1 — <small, verifiable unit>
- [ ] Task 1.2 — …

## Phase Details
- Issue: <what is broken / what is being built>
- What to fix: <change required>
- Where to fix: <file/location>
- Dependent changes: <callers/tests/UI affected>
- Docs to update: <project MD files, if any>

## Verification
- [ ] <command> → <result> (<date>)
- [ ] manual check: <specific behavior>

## Notes & Blockers
- <findings from think-first rounds, surprises>
- [!] BLOCKED: <reason> — needs user input on …
```

## Status Vocabulary (fixed — do not invent variants)

| Mark | Meaning |
|---|---|
| `[ ]` | Pending — not started |
| `[~]` | In Progress — started, not verified |
| `[x]` | Done — completed AND verified |
| `[!]` | Blocked — waiting on user/external, reason inline |
| `[-]` | Dropped — removed WITH user consent, reason inline |

**Roll-up rule:** any `[!]` → Blocked; else any `[~]` or mix of `[x]`+`[ ]` →
In Progress; all `[ ]` → Pending; all `[x]`/`[-]` → Done. PLAN.md status derives
from tracks the same way.

## Mini Plan (SMALL tasks)

One track, one phase, 1–3 tasks. Use the same `PLAN.md` + `TRACK-1_*.md` files.
Context Proof and verification evidence are still mandatory. Omit Decisions and
Rollback only when risk is Low and no real decision was made.

## Update Discipline

- Status flips the moment a subtask finishes — never batched to end of session.
- `[!] BLOCKED:` note must be paired with flipping the task mark to `[!]`.
- New discovered impact → add to Impact Map + task to the right track before continuing.
- Verification needs evidence: command, result, date. A bare checkbox is not evidence.
- On interruption, update `Resume Here` before stopping.
- Keep tasks to one line; no narrative.

## Plans Index

The project `AGENTS.md` Plans Index is a derived table. It can be rebuilt from
each `PLAN.md` status and track table; the doctor checks for orphan rows and
folders missing from the index. One row per plan, newest first.

## Archive

Done plans stay as history. When the index grows unwieldy, move old Done plans to
`plans/archive/` with user consent and keep the index row marked `Archived`.
Never delete a plan without consent.

## Resumption Procedure (any AI, cold start)

1. Project `AGENTS.md` → Plans Index → newest non-Done plan folder. No index?
   List `plans/*/PLAN.md` newest first.
2. Read `PLAN.md`: Problem, Context Proof, Impact Map, Tracks, Decisions, Open
   Questions, Resume Here.
3. Check `git status` and the current code; reconcile any stale status against
   reality before editing.
4. First track whose status ≠ Done/Dropped → first phase with In Progress or next
   Pending task → resume there.
5. Read Notes & Blockers. Blocked needing user input? Ask. Otherwise continue T3.
6. Never restart a plan from scratch — the file IS the context.

## Common Mistakes

- Writing a plan nobody reads, or writing it after coding — plan theater.
- Marking `[x]` because code compiled, without verification evidence — status theater.
- Planning only the file being edited instead of the whole impact chain.
- Leaving Context Proof empty, then guessing which docs mattered.
- Updating the Plans Index by hand and letting it drift from the plan folders.
- Keeping a stale plan open for weeks without a blocker note.
