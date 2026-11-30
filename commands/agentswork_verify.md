# /agentswork_verify

**Purpose:** Run the checks and record evidence. Do not mark Done on a failure.

**Use when:** A phase is implemented, before close-out, or the user says "verify",
"test it", "check it".

**Steps:**

1. Read the plan's Verification section and the project Commands.
2. Run the stack-appropriate checks: lint → typecheck → build → tests → manual.
3. Record each result as `<command> → <result> (<date>)` in the track file.
4. Compare the result to the Think-First prediction. A contradiction is new
   information; loop back before changing more code.
5. Report pass/fail and the next step. Only passing checks may flip `[x]`.

**Output:** Evidence log, pass/fail, next step.

**Stop if:** Two verification attempts fail for the same reason; the test
infrastructure is missing (record manual steps instead); a failure reveals a
scope change.
