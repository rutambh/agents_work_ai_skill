# /agentswork_review

**Purpose:** Self-review the change against the plan before claiming done.

**Use when:** Before `/agentswork_close`, before a commit, or the user says "review this".

**Steps:**

1. Read the plan Impact Map and the current diff.
2. Check every changed file is in the Impact Map; flag scope creep.
3. Check for debug prints, commented-out code, TODOs, temporary files.
4. Check for secrets, tokens, passwords, real user data in code/tests/logs.
5. Check generated files and lockfiles were not hand-edited.
6. Check tests cover the new behavior; existing tests still pass.
7. Check docs/commands/traps were updated when behavior or setup changed.
8. Check statuses and `Resume Here` are current.
9. Report findings by severity: blocker / major / minor.

**Output:** Review report with required fixes.

**Stop if:** Any blocker finding; the diff cannot be reconciled with the plan.
