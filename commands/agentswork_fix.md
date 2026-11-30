# /agentswork_fix

**Purpose:** Fix a small bug with a mini plan and evidence.

**Use when:** The user reports a bug that looks like a single file or one obvious
file pair.

**Steps:**

1. Triage. If the fix touches 3+ files, architecture, data, auth, payments, or
   migrations, switch to `/agentswork_plan`.
2. Create a mini plan: one track, one phase, 1–3 tasks.
3. Reproduce the bug. Record the exact symptom and command.
4. Find the root cause with evidence. No guess-fixing.
5. Apply the minimal fix. Check dependent bugs (callers, tests, UI).
6. Verify the reported symptom is gone; run the relevant checks; record evidence.
7. Close with `/agentswork_close`.

**Output:** Mini plan, fix, evidence.

**Stop if:** Not reproducible; root cause unknown after three rounds; the fix
needs an architecture change; the bug is actually a feature request.
