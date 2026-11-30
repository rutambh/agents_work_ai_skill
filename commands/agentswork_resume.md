# /agentswork_resume

**Purpose:** Continue interrupted work from the plans folder without restarting.

**Use when:** A new session starts, the user says "continue", "resume", or "where
were we".

**Steps:**

1. Read the project `AGENTS.md` → Plans Index → newest non-Done plan folder.
   No index? List `plans/*/PLAN.md` newest first.
2. Read `PLAN.md`: Problem, Context Proof, Impact Map, Tracks, Decisions, Open
   Questions, Resume Here.
3. Check `git status` and the current code. Reconcile stale statuses against
   reality before editing.
4. Read the active track's Notes & Blockers.
5. Report: current state, next action, blockers.
6. Continue the first non-Done track/phase/task via `/agentswork_build`.

**Output:** State report, next action, blockers.

**Stop if:** Plan is missing or ambiguous; approval is missing; a blocker needs
the user; statuses contradict the code and cannot be reconciled.
