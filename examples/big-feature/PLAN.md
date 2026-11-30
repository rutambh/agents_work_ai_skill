# Plan: Add CSV export for session history

**Status:** `[~]`
**Risk:** Medium
**Created:** 2026-11-28 · **Last worked:** 2026-11-28
**Approved by user:** 2026-11-28 — "Yes, add CSV export with a share sheet."

## Problem Statement

Users can view session history but cannot export it. Add a CSV export that writes
the current profile's sessions to a temporary file and opens the system share
sheet. No network, no new permissions.

## Goals / Non-Goals

- Goal: export session history as CSV from the history screen.
- Goal: include date, duration, tremor frequency, tap rate, and notes.
- Non-goal: cloud upload, PDF export, or automatic scheduled exports.
- Non-goal: changing the database schema.

## Context Proof

- Docs read: `docs/database.md` — session schema; `docs/ui.md` — history screen;
  `docs/permissions.md` — zero-network rule.
- Docs skipped: `docs/cicd.md` — no release pipeline change.
- Code chain scanned: session repository, history screen, platform share service,
  existing tests, Android manifest permissions.

## Assumptions

- [x] The share sheet can be opened without a new permission — verified in the
  platform channel docs and the existing share service.
- [ ] CSV escaping is handled by the existing `CsvCodec` utility — verify before
  writing the formatter.

## Impact Map

| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | `session.dart` | Add a `toCsvRow()` mapper | 1 |
| api/logic | `session_repository.dart`, `csv_exporter.dart` | Read sessions, build CSV, write temp file | 1 |
| state | `history_controller.dart` | Expose export state (idle/working/error) | 2 |
| ui | `history_screen.dart` | Add Export action + progress/error | 2 |
| tests | `test/csv_exporter_test.dart`, `test/history_screen_test.dart` | Unit + widget tests | 3 |
| configs/env | N/A | No new dependency or permission | — |
| docs | `docs/ui.md`, `docs/database.md`, `CHANGELOG.md` | Document export and CSV columns | 3 |

## Tracks

| Track | File | Scope | Status |
|---|---|---|---|
| 1 | `TRACK-1_data.md` | Mapper, exporter, temp file | `[x]` |
| 2 | `TRACK-2_ui.md` | Export action, progress, error | `[~]` |
| 3 | `TRACK-3_tests.md` | Unit, widget, docs | `[ ]` |

## Decisions Log

- 2026-11-28 — Use the existing platform share service instead of a new package —
  no dependency, no permission.
- 2026-11-28 — Export the current profile only — matches the history screen scope.

## Open Questions

- [x] Should notes be included? — Yes, user approved on 2026-11-28.

## Risks / Rollback

- Risk: Medium — file writing and share intents can fail on some devices.
- Rollback: hide the Export action behind the existing feature flag and remove the
  temp file; no schema change to undo.

## Resume Here

- Last action: Track 2 UI wired; export button works in the emulator.
- Next action: Track 2 error state + Track 3 tests.
- Blockers: none.
