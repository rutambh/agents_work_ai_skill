# Track 2: UI — Add CSV export

**Status:** `[~]`

## Phase 1: Export action

- [x] Task 1.1 — Add Export action to the history screen
- [x] Task 1.2 — Show progress while the file is written
- [ ] Task 1.3 — Show a clear error with retry when export fails

## Phase Details

- Issue: Users need a visible, accessible export action.
- What to fix: add the action, progress state, and error state; open the share
  sheet on success.
- Where to fix: `lib/features/sessions/presentation/history_screen.dart`,
  `history_controller.dart`.
- Dependent changes: share service, tests.
- Docs to update: `docs/ui.md`.

## Verification

- [ ] `flutter analyze` → pending
- [ ] `flutter test test/history_screen_test.dart` → pending
- [ ] manual check: export at 2.0× text scale, no overflow; share sheet opens
  (2026-11-28 partial)

## Notes & Blockers

- Error state still needs a retry action. No blocker.
