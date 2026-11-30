# Plan: Fix empty-state crash in settings screen

**Status:** `[x]`
**Risk:** Low
**Created:** 2026-11-28 · **Last worked:** 2026-11-28
**Approved by user:** 2026-11-28 — "Fix the crash when there are no profiles."

## Problem Statement

Opening Settings with zero saved profiles throws a null error because the screen
reads `profiles.first` before checking whether the list is empty.

## Goals / Non-Goals

- Goal: show the empty state instead of crashing.
- Non-goal: redesign the settings screen or add profile creation.

## Context Proof

- Docs read: `docs/ui.md` — settings screen states; `docs/testing.md` — widget
  test commands.
- Docs skipped: `docs/api.md` — no sensor/API change.
- Code chain scanned: `settings_screen.dart`, profile provider, existing widget
  tests, `docs/ui.md`.

## Assumptions

- [x] The profile list can be empty on first launch — verified by the
  `ProfileController` constructor and the failing test.

## Impact Map

| Area | Files/locations | Change needed | Track |
|---|---|---|---|
| data/models | N/A | No model change | — |
| api/logic | `profile_controller.dart` | Expose an `isEmpty` guard | 1 |
| state | `settings_screen.dart` | Read the guard before `.first` | 1 |
| ui | `settings_screen.dart` | Render the existing empty state | 1 |
| tests | `test/settings_screen_test.dart` | Add empty-list case | 1 |
| configs/env | N/A | No config change | — |
| docs | N/A | Behavior already documented | — |

## Tracks

| Track | File | Scope | Status |
|---|---|---|---|
| 1 | `TRACK-1_fix.md` | Guard, empty state, test | `[x]` |

## Decisions Log

- 2026-11-28 — Reuse the existing empty-state widget instead of adding a new
  screen — smallest change, consistent UI.

## Open Questions

- None.

## Risks / Rollback

- Risk: Low. The change only affects the zero-profile branch.
- Rollback: revert the two-line guard and the test.

## Resume Here

- Last action: fix verified.
- Next action: none.
- Blockers: none.
