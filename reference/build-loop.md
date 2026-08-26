# Build Loop — chain building & think-first discipline

## Purpose

The build phase is where agents burn trust and tokens: changing one file while three others silently break, or retrying the same failed idea in circles. This file defines the two disciplines that prevent both — chain building (what to touch) and the think-first loop (when to touch it).

## 0. Tools First

Before writing anything non-trivial: scan available skills/MCPs/plugins (project Registry + environment) and use whatever genuinely helps — schema tools, test runners, browser QA, doc generators. Hand-rolling what a proven tool does is a defect. Note usage in the active track's Notes ("used X for Y") so future sessions know.

Do not load tools speculatively "just in case" — registry line says when to reach for it.

## 1. Chain Building

A change is a SET of coordinated edits across impacted areas — never a single file.

Per phase (from the track file):
1. Collect every file/location listed for this phase's tasks in the Impact Map.
2. Complete ALL of them before verification — a half-chain (migration without model update) is worse than an unstarted one.
3. Verify the whole chain once: lint → typecheck → build → tests, as applicable to the stack. Fix failures within this chain before advancing.
4. Flip statuses, then move to the next phase.

SMALL tasks use the same principle in miniature — the mini impact scan: list everything the change touches (callers, imports, types, styles, tests). Surprised by the count? Reclassify BIG at T0 and plan.

## 2. The Think-First Loop

Run before EVERY change set (every task for SMALL; every phase/task for BIG):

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
              └── yes ──► IMPLEMENT ──► VERIFY vs prediction
```

- Confidence means: you can state the expected outcome AND how you will verify it. Not vibes.
- If verification contradicts the prediction, that is NEW information → loop again from 2 with the finding recorded.

### Token Guardrail (Hard Rule 7)

Count rethink rounds that produce NO new information (no new failing test, no new reading result, no new hypothesis).

- Round 1–2: normal analysis.
- Round 3: stop. Write findings so far into the track's Notes, then present the user a compact choice: what you tried, why it dead-ends, 2–3 candidate paths forward.
- Never re-run the same analysis on the same inputs expecting different output.

Rest is allowed between rounds only when it gathers information (run the test, read the actual file, reproduce the bug) — thinking harder about unchanged evidence does not count as progress.

## 3. Verification Rules

- Verify once per logical chain (per phase), not after every keystroke — but always before flipping a status to Done.
- "Done" = code written AND checks pass AND behavior matches the prediction from step 2.
- Stack-appropriate minimum: syntax/lint, types, build, relevant tests. No test infra? State that and verify manually with concrete steps, recording them in Notes.

## Common Mistakes

- Editing the obvious file first, discovering the chain afterwards — the Impact Map exists to prevent exactly this.
- Calling a subtask Done because the code compiled (compiled ≠ verified).
- Treating round 4 of the same analysis as diligence — it is the token-burn loop; the guardrail exists because it always feels productive from inside.
- Loading six MCP servers for a copy change "to be thorough" — triage applies to tooling too.
