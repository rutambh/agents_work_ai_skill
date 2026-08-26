# Memory — lessons, common fixes, user workstyle

## Purpose

Every implementation teaches something: a recurring bug pattern, a tool quirk, a preference the user had to repeat twice. Without capture, the next session pays full price again. This protocol records those learnings as one-line memories in the AGENTS.md files — small enough to load every session, specific enough to act on.

## What Gets Remembered (T4 close-out, every task)

1. **Lessons & Common Fixes** → project `AGENTS.md`. Anything future sessions on THIS repo need: recurring errors + their actual root cause/fix, environment quirks, "the test suite needs X running first", framework version traps.
2. **User Workstyle** → both files. Project-level: how this user works on this repo (review habits, preferred check-in points). Global-level: cross-project patterns (batched questions vs drip, wants options before decisions, prefers direct fixes over proposals).
3. Nothing else. Memory is not a diary; if it would not change a future decision, it does not get recorded.

## Entry Formats (one line each)

```markdown
# Lessons & Common Fixes
[auth] login 401 after deploy → JWT clock skew between services → synced server times
[tests] e2e suite fails locally → emulator must run before pytest → start device first
[deps] upgrade breaks build → plugin pinned at 4.2 in lockfile → bump lockfile explicitly

# User Workstyle
prefers questions batched once per phase, not one-by-one
wants 2–3 options with a recommendation before any destructive change
```

Format rule for lessons: `[area] symptom/context → root cause → fix`. If you cannot fill all three parts, you have not finished learning it — record what is known with the missing part marked `?` and complete it when discovered.

## Where Entries Go

| Insight type | File | Section |
|---|---|---|
| Repo-specific fix/quirk | project `AGENTS.md` | Lessons & Common Fixes |
| How user works on this repo | project `AGENTS.md` | User Workstyle |
| Cross-project workstyle pattern | global file | Workstyle Notes |
| Decision rationale for a plan | that plan's PLAN.md | Decisions Log |

When in doubt between global and project: does it apply outside this repo? No → project.

## Timing & Triggers

- **T4 mandatory pass** after every task — even SMALL ones ("no lesson" is a valid outcome; skipping the pass is not).
- Mid-task when the user states a notable preference or correction ("always ask before touching migrations") — record immediately, do not wait for close-out.
- When the user says "remember this" — convert to format, place in correct section, confirm placement.
- When a recorded lesson turns out wrong or incomplete — append the corrected line; never silently rewrite history entries without consent.

## Caps & Compaction

- Each memory section stays ≤ ~20 lines. Beyond that, propose compaction: merge duplicates, promote still-relevant entries, archive stale ones.
- Compaction/deletion ONLY with explicit user consent (Hard Rule: delete nothing silently). Suggest it proactively at T4 when a section overflows.
- Secrets never enter memory — names/locations only (`hygiene.md`).

## Anti-Patterns

- Recording everything: "user said hello" is not workstyle. Signal only.
- Vague lines: "sometimes tests fail" helps nobody — symptom, cause, fix or it is not done.
- Duplicating across files because placement felt ambiguous — pick per the table above.
- Letting Lessons grow unbounded instead of proposing compaction.
