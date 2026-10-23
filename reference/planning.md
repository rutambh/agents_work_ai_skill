# Planning System — the plans/ folder

## Purpose

Big and small implementations must survive interruption, context loss, and AI handoff. The plans folder is durable state: any AI opens it cold and knows what was decided, what is done, what comes next. **No plan file → no work.**

## When to Create

Every task (SMALL or BIG). SMALL tasks use a single track with a single phase. Never skip planning.

## Structure

```
plans/
  2026-10-23_fix-login/
    PLAN.md                  # master index — read first
    TRACK-1_fix.md           # one file per work stream
```

Folder name: `YYYY-MM-DD_<short-kebab-slug>`. Collision → suffix `-2`.
Monorepo: `plans/` at the root of the target package; cross-package → repo root.

## PLAN.md Anatomy

```markdown
# Plan: <task title>

**Status:** In Progress | Done | Dropped
**Created:** YYYY-MM-DD · **Last worked:** YYYY-MM-DD

## Problem Statement
<what and why, user's words where possible>

## Goals / Non-Goals
- Goal: …
- Non-goal: …

## Impact Map
| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | … | … | 1 |
| api/logic | … | … | 2 |
| state | … | N/A — reason | — |
(Cover ALL areas: data, api, state, ui, tests, configs, docs. Mark N/A with reason.)

## Tracks
| Track | File | Scope | Status |
|---|---|---|---|
| 1 | TRACK-1_fix.md | … | Pending |

## Decisions Log
- YYYY-MM-DD — <decision> — <because>

## Open Questions
- [ ] <question> — asked <date>, awaiting user
```

Every area row exists even when N/A — proves the area was checked. Open Questions asked to user, never silently resolved.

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
- [ ] lint / typecheck / build / tests pass across the chain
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

**Roll-up rule:** any `[!]` → Blocked; else any `[~]` or mix of `[x]`+`[ ]` → In Progress; all `[ ]` → Pending; all `[x]`/`[-]` → Done. PLAN.md status derives from tracks the same way.

## Update Discipline

- Status flips the moment a subtask finishes — never batched to end of session.
- `[!] BLOCKED:` note must be paired with flipping the task mark to `[!]`.
- New discovered impact → add to Impact Map + task to the right track before continuing.
- Keep tasks to one line; no narrative.

## Resumption Procedure (any AI, cold start)

1. Project AGENTS.md → Plans Index → newest non-Done plan folder.
2. Read PLAN.md: Problem, Impact Map, Tracks, Decisions, Open Questions.
3. First track whose status ≠ Done/Dropped → open it.
4. First phase with In Progress or next Pending task → resume there.
5. Read Notes & Blockers. Blocked needing user input? Ask. Otherwise continue T3.
6. Never restart a plan from scratch — the file IS the context.
