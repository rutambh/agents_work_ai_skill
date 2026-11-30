# /agentswork_handoff

**Purpose:** Stop mid-task without losing context for the next AI.

**Use when:** The session is ending, the user says "handoff", "stop here", or a
blocker prevents progress.

**Steps:**

1. Update task statuses and Notes with what is actually true.
2. Write/refresh `Resume Here` in `PLAN.md`:
   - Last action
   - Next action
   - Blockers
   - Files touched
3. Record any verification evidence gathered so far.
4. Report what the next AI should read first and what not to redo.

**Output:** Handoff block, status summary.

**Stop if:** Statuses cannot be reconciled with the code; say so explicitly
instead of guessing.
