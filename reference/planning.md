# Planning System — the plans/ folder

## Purpose

Big implementations must survive interruption, context loss, and handoff between AI sessions. The plans folder is durable state: any AI (or human) opens it cold and knows exactly what was decided, what is done, and what comes next. **No plan file → no big build.**

## When to Create a Plan

BIG per T0 triage: new features/endpoints/screens/modules; changes spanning 3+ files or multiple areas (data + API + UI); architecture/data-model/schema/auth/payment work; anything where mistakes cost real rework.

Never for SMALL tasks. Ceremony for a one-line fix wastes more than it protects.

## Structure: one folder per task

```
plans/
  2026-08-25_user-authentication/
    PLAN.md                  # master index — read this first
    TRACK-1_data.md          # one file per work stream
    TRACK-2_api.md
    TRACK-3_ui.md
```

Folder name: `YYYY-MM-DD_<short-kebab-slug>` (creation date + task). Collision → suffix `-2`.

Monorepo: place `plans/` at the root of the package the change targets; cross-package changes go at the repo root.

## PLAN.md anatomy

```markdown
# Plan: <task title>

**Status:** In Progress | Done | Dropped
**Created:** YYYY-MM-DD · **Last worked:** YYYY-MM-DD

## Problem Statement
<what and why, in the user's words where possible>

## Goals / Non-Goals
- Goal: …
- Non-goal: …

## Impact Map (the chain)
| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | … | … | 1 |
| api/logic | … | … | 2 |
| state | … | N/A — reason | — |
| ui | … | … | 3 |
| tests | … | … | each |
| configs/env | … | N/A — reason | — |
| docs | … | … | last |

## Tracks
| Track | File | Scope | Status |
|---|---|---|---|
| 1 | TRACK-1_data.md | … | Pending |

## Decisions Log
- YYYY-MM-DD — <decision> — <because>

## Open Questions
- [ ] <question> — asked <date>, awaiting user
```

Rules: every area row exists even when N/A (with reason) — an explicit "N/A" proves the area was checked. Open Questions are asked to the user at T1/T2, never silently resolved by guessing.

## TRACK-N_<name>.md anatomy

```markdown
# Track N: <name> — <task title>
**Status:** Pending | In Progress | Done | Blocked | Dropped

## Phase 1: <phase name>
- [ ] Task 1.1 — <small, verifiable unit>
- [ ] Task 1.2 — …

## Phase 2: <phase name>
- [~] Task 2.1 — … (in progress)

## Verification
- [ ] lint / typecheck / build / tests pass across the chain
- [ ] manual check: <specific behavior>

## Notes & Blockers
- <findings from think-first rounds, tooling used, surprises>
- [!] BLOCKED: <reason> — needs user input on …
```

Phases group small tasks into verifiable milestones (e.g., Phase: schema migration → Phase: service layer → Phase: endpoint). A task is small enough when it can be done and verified in one sitting without hidden assumptions.

## Status Vocabulary (fixed — do not invent variants)

| Mark | Meaning |
|---|---|
| `[ ]` Pending | not started |
| `[~]` In Progress | started, not verified |
| `[x]` Done | completed AND verified |
| `[!]` Blocked | waiting on user decision / external cause — reason inline |
| `[-]` Dropped | removed WITH user consent, reason inline |

Roll-up is mechanical, not judgment: a TRACK's status derives from its tasks — any `[!]` → **Blocked**; else any `[~]` (or a mix of `[x]` + `[ ]`) → **In Progress**; all `[ ]` → **Pending**; every task `[x]`/`[-]` → **Done**. PLAN.md Status derives from its tracks the same way. A plan is Done only when all tracks are Done/Dropped. Phases themselves carry no status field — they are milestones over their task lists.

## Update Discipline

- Status flips happen the moment a subtask finishes — never batched to end of session.
- A `- [!] BLOCKED:` line in Notes & Blockers MUST be paired with flipping the affected task's mark to `[!]` — the note records why, the task mark records state.
- PLAN.md **Last worked** date updates whenever any status inside the plan changes.
- Think-first findings, tool usage, and surprises go into Notes as they occur.
- New discovered impact → add row to Impact Map + task to the right track before continuing.
- Deviation from an acknowledged plan → log in Decisions, tell the user at the next natural pause.

## Resumption Procedure (any AI, cold start)

1. Project AGENTS.md → Plans Index → newest non-Done plan folder.
2. Read PLAN.md: Problem, Impact Map, Tracks rollup, Decisions, Open Questions.
3. First track whose status ≠ Done/Dropped → open it.
4. First phase with an In Progress or next Pending task → that is where work resumes.
5. Read Notes & Blockers fully. Blocked needing user input? Ask — nothing else. Otherwise continue T3.
6. Never restart a plan from scratch because context was lost; the file IS the context.

If no Plans Index entry exists but a plans/ folder does (protocol adopted mid-project), scan the folder directly using step 2 onward.
