# /agentswork_build

**Purpose:** Execute an approved plan, one phase at a time, across the full
impact chain.

**Use when:** The user says "build it", "go ahead", "implement the plan", or an
approved plan is ready.

**Steps:**

1. Read the project `AGENTS.md`, the plan, the relevant docs, and the code chain.
2. Verify the `Approved by user` record. Missing or stale → stop and ask.
3. Confirm the current track/phase from the plan.
4. Build one phase across ALL impacted files.
5. Run the Think-First Loop before every change set: problem → predict →
   break-check → implement → verify.
6. Apply stop triggers and the scope gate.
7. Verify the chain; record evidence (command + result + date); update statuses.
8. Advance to the next phase. When all tracks are done, run `/agentswork_close`.

**Output:** Files changed, evidence, statuses, next step.

**Stop if:** No approval; blocker; high-risk action without rollback; scope creep;
two failed verification attempts; three no-new-info rounds.
