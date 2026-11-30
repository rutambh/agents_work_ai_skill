# Memory — lessons, common fixes, user workstyle

## Purpose

Every implementation teaches something. Without capture, the next session pays
full price again. This protocol records learnings as one-line memories in
`AGENTS.md` — small enough to load every session, specific enough to act on.

## What Gets Remembered (T4 close-out)

1. **Lessons & Common Fixes** → project `AGENTS.md`. Recurring errors + root
   cause/fix, environment quirks, framework traps.
2. **User Workstyle** → project `AGENTS.md`. Project-level: how the user works on
   this repo. Cross-project patterns (batched questions, wants options before
   decisions, prefers direct fixes) go to the optional global file when one is
   configured; with no global file (multi-host setup), record them in the
   project's User Workstyle and keep them consistent across projects.
3. **Durable decisions** → project docs (`docs/decisions.md`) or the plan's
   Decisions Log. Promote architecture decisions out of the plan at close-out.

If it would not change a future decision, it does not get recorded.

## Entry Format (one line each)

```markdown
# Lessons & Common Fixes
[auth] login 401 after deploy → JWT clock skew between services → synced server times
[tests] e2e suite fails locally → emulator must run before pytest → start device first

# User Workstyle
prefers questions batched once per phase, not one-by-one
wants 2–3 options with a recommendation before any destructive change
```

Lessons format: `[area] symptom/context → root cause → fix`. Missing a part? Mark
with `?`, complete when discovered.

## Placement

| Insight type | File | Section |
|---|---|---|
| Repo-specific fix/quirk | project `AGENTS.md` | Lessons & Common Fixes |
| How user works on this repo | project `AGENTS.md` | User Workstyle |
| Cross-project workstyle | optional global file (if configured), else project `AGENTS.md` | Workstyle Notes / User Workstyle |
| Decision rationale for a plan | that plan's `PLAN.md` | Decisions Log |
| Durable architecture decision | project `docs/decisions.md` | ADR entry |

When in doubt: does it apply outside this repo? No → project.

## Timing

- **T4 mandatory pass** after every task — "no lesson" is valid; skipping the
  pass is not.
- Mid-task user corrections or "remember this" → record immediately, don't wait
  for close-out.
- Stale/wrong entry → append a corrected line; never silently rewrite without
  consent.
- On interruption, update `Resume Here` in the plan before stopping.

## Caps & Compaction

- Each section ≤ ~20 lines. Beyond that → propose compaction: merge duplicates,
  archive stale.
- Compaction ONLY with explicit user consent (Hard Rule 5). Proactively suggest
  at T4 overflow.
- Secrets never enter memory — names/locations only.
- One line per entry; no prose paragraphs.

## What Not to Remember

- Secrets, tokens, passwords, or real user data.
- Temporary debugging details that will be false tomorrow.
- Information already in project docs — link to the doc instead.
- A guess or unverified assumption; verify first, then record.
