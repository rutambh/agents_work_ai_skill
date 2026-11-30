# Build Loop — chain building, think-first, verification

## Purpose

The build phase is where agents burn trust and tokens: changing one file while
three others silently break, or retrying the same failed idea in circles. Two
disciplines prevent both — chain building (what to touch) and the think-first
loop (when to touch it).

## 0. Context First

Before writing anything non-trivial: read the project `AGENTS.md`, the MD docs
relevant to the task, and the code chain. Relevant docs are mandatory; if none
exist, say so. Record what you read in the plan's Context Proof. Docs may be
stale — code is truth. Do not assume any external capability exists.

## 1. Chain Building

A change is a SET of coordinated edits across impacted areas — never a single
file.

Per phase (from the track file):

1. Collect every file/location for this phase's tasks from the Impact Map.
2. Complete ALL before verification — a half-chain is worse than an unstarted one.
3. Verify the whole chain: lint → typecheck → build → tests → manual, as applicable.
4. Record evidence, flip statuses, move to the next phase.

SMALL tasks: same principle via the mini impact scan. Surprised by the count?
Reclassify BIG and write the full plan.

## 2. The Think-First Loop

Run before EVERY change set:

```
        ┌────────────────────────────────────────────┐
        │ 1. PROBLEM — restate exactly what we fix   │
        └──────────────────┬─────────────────────────┘
                           ▼
        ┌────────────────────────────────────────────┐
        │ 2. PREDICT — if I make change X,           │
        │    expected outcome is Y because Z         │
        └──────────────────┬─────────────────────────┘
                           ▼
        ┌────────────────────────────────────────────┐
        │ 3. BREAK-CHECK — what could X break,       │
        │    where? (impacted surfaces list)         │
        └──────────────────┬─────────────────────────┘
                     confident?
              ├── no, new info found ──► back to 2 (round+1)
              └── yes ──► 4. IMPLEMENT ──► 5. VERIFY vs prediction
```

- Confident = can state expected outcome AND how to verify it.
- Verification contradicts prediction = NEW info → loop again from 2.

### Stop Triggers

Stop, write findings, and present 2–3 paths when any of these happens:

- Three rethink rounds produce no new information.
- The change would delete or migrate data.
- The change touches auth, payments, permissions, or secrets.
- A new dependency is needed.
- CI/CD, environment variables, or deploy config must change.
- The work needs a file/area outside the Impact Map.
- Two verification attempts fail for the same reason.
- The same error repeats without new evidence.

Never re-run the same analysis on unchanged inputs.

## 3. Scope Gate

No editing a new file or area until it is added to the Impact Map and the plan is
updated. No "while here" refactors. If the user asks for an unrelated fix, record
it as a new task/plan instead of bundling it.

## 4. Focus Protocol

**Bug fix (strict order):**

1. Solve the actual issue first — reproduce, find root cause with evidence, apply
   a minimal fix, verify the reported symptom is gone.
2. Dependent bugs — scan callers/tests/UI affected by the fix; fix regressions
   introduced by the change.
3. Fallback — only if needed (graceful degradation, feature flag), and only after
   the core fix is verified.

**Feature (strict order):**

1. Clarity gate → impact map (all areas).
2. Plan (big) → approval recorded.
3. Chain-build one phase across all impacted files → verify chain → status → next.
4. Think-First Loop before every change set; stop triggers apply.
5. Close-out: statuses, plans index, memory, docs.

## 5. Verification Rules

- Verify once per logical chain (per phase), not per keystroke — but always
  before flipping Done.
- "Done" = code written AND checks pass AND behavior matches the prediction AND
  evidence is recorded.
- Stack-appropriate minimum: syntax/lint, types, build, relevant tests. No test
  infra? Verify manually and record the steps in Notes.
- Evidence format: `<command> → <result> (<date>)`. A bare `[x]` is not evidence.
- High-risk changes need an extra manual check and a rollback note.

## 6. Review Checklist

Before close-out, review the diff against the plan:

- [ ] Every changed file is in the Impact Map; no scope creep.
- [ ] No debug prints, commented-out code, TODOs, or temporary files.
- [ ] No secrets, tokens, passwords, or real user data in code/tests/logs.
- [ ] Generated files and lockfiles were not hand-edited.
- [ ] Tests cover the new behavior; existing tests still pass.
- [ ] Docs/commands/traps updated when behavior or setup changed.
- [ ] Statuses and `Resume Here` are current.

## Common Mistakes

- Editing the obvious file first, discovering the chain afterwards — the Impact
  Map prevents this.
- Calling Done because code compiled (compiled ≠ verified).
- Round 4 of the same analysis feeling productive — it is the token-burn loop;
  the guardrail caps at 3.
- Reading every project MD file for a small change — read the relevant ones.
- Bundling an unrelated fix because it was "right there" — scope gate.
