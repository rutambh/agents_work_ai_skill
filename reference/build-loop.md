# Build Loop — chain building & think-first discipline

## Purpose

The build phase is where agents burn trust and tokens: changing one file while three others silently break, or retrying the same failed idea in circles. Two disciplines prevent both — chain building (what to touch) and the think-first loop (when to touch it).

## 0. Context First\n\nBefore writing anything non-trivial: read ALL project MD files/documents (any location) and scan the codebase chain. Docs may be stale - code is truth. Do not assume any external capability. Note which files informed the work in the active track's Notes.

## 1. Chain Building

A change is a SET of coordinated edits across impacted areas — never a single file.

Per phase (from the track file):
1. Collect every file/location for this phase's tasks from the Impact Map.
2. Complete ALL before verification — a half-chain is worse than an unstarted one.
3. Verify the whole chain: lint → typecheck → build → tests, as applicable.
4. Flip statuses, move to next phase.

SMALL tasks: same principle via the mini impact scan — list everything the change touches. Surprised by the count? Reclassify BIG.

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

### Token Guardrail (Hard Rule 7)

Count rethink rounds producing NO new information:

- Round 1–2: normal analysis.
- Round 3: **stop.** Write findings into track Notes, present user 2–3 paths forward.
- Never re-run the same analysis on unchanged inputs.

## 3. Focus Protocol

**Bug fix (strict order):**
1. Solve the actual issue first — reproduce, find root cause with evidence, apply minimal fix, verify the reported symptom is gone.
2. Dependent bugs — scan callers/tests/UI affected by the fix; fix regressions introduced.
3. Fallback — only if needed (graceful degradation, feature flag), and only after the core fix is verified.

No "while here" refactors.

**Feature (strict order):**
1. Clarity gate → impact map (all areas).
2. Plan (big) → acknowledge.
3. Chain-build one phase across all impacted files → verify chain → status → next.
4. Think-First Loop before every change set; 3 no-new-info rounds → stop.
5. Close-out: statuses, plans index, memory.

## 4. Verification Rules

- Verify once per logical chain (per phase), not per keystroke — but always before flipping Done.
- "Done" = code written AND checks pass AND behavior matches prediction from step 2.
- Stack-appropriate minimum: syntax/lint, types, build, relevant tests. No test infra? Verify manually, record steps in Notes.

## Common Mistakes

- Editing the obvious file first, discovering the chain afterwards — the Impact Map prevents this.
- Calling Done because code compiled (compiled ≠ verified).
- Round 4 of the same analysis feeling productive — it is the token-burn loop; guardrail caps at 3.
- Reading every project MD file for a small change — use Context Sources.

