# Track 1: Empty-state guard — Fix empty-state crash

**Status:** `[x]`

## Phase 1: Guard and test

- [x] Task 1.1 — Add `isEmpty` guard in `profile_controller.dart`
- [x] Task 1.2 — Render the existing empty-state widget in `settings_screen.dart`
- [x] Task 1.3 — Add the empty-list widget test

## Phase Details

- Issue: `profiles.first` throws when the list is empty.
- What to fix: check `isEmpty` before reading the first profile; show the
  existing empty state.
- Where to fix: `lib/features/profiles/profile_controller.dart`,
  `lib/features/settings/settings_screen.dart`.
- Dependent changes: widget test only.
- Docs to update: none — behavior already matches `docs/ui.md`.

## Verification

- [x] `flutter analyze` → No issues found (2026-11-28)
- [x] `flutter test test/settings_screen_test.dart` → 6 passed (2026-11-28)
- [x] manual check: fresh install with zero profiles shows empty state, no crash
  (2026-11-28)

## Notes & Blockers

- The empty-state widget already existed; no new UI needed.
