# /agentswork_close

**Purpose:** Finish a task cleanly: statuses, index, memory, docs, report.

**Use when:** All tracks are Done, or the user says "close it", "finish", "wrap up".

**Steps:**

1. Verify every task has evidence and the final status is truthful.
2. Update `PLAN.md` status and the track roll-up.
3. Add/update the Plans Index row in the project `AGENTS.md`.
4. Memory pass: append one-line lessons/workstyle entries; propose compaction if
   a section exceeds ~20 lines.
5. Docs sync: promote durable decisions to project docs; add new docs to Context
   Sources.
6. Run the review checklist (`/agentswork_review`).
7. Report: files changed, verification results, what was remembered, next steps.

**Output:** Close-out report.

**Stop if:** Any task lacks evidence; a blocker remains; docs or statuses are
stale.
