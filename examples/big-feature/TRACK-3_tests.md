# Track 3: Tests and docs — Add CSV export

**Status:** `[ ]`

## Phase 1: Tests

- [ ] Task 1.1 — Unit tests for escaping, empty history, and large history
- [ ] Task 1.2 — Widget test for export success, progress, and error
- [ ] Task 1.3 — Manual check on a physical device share sheet

## Phase 2: Docs

- [ ] Task 2.1 — Update `docs/ui.md` and `docs/database.md`
- [ ] Task 2.2 — Add the CHANGELOG entry

## Phase Details

- Issue: Export behavior and CSV columns need coverage and documentation.
- What to fix: add the tests and docs listed above.
- Where to fix: `test/`, `docs/`, `CHANGELOG.md`.
- Dependent changes: none.
- Docs to update: `docs/ui.md`, `docs/database.md`, `CHANGELOG.md`.

## Verification

- [ ] `flutter test` → all tests pass (date)
- [ ] `flutter analyze` → clean (date)
- [ ] manual check: CSV opens correctly on desktop and mobile (date)

## Notes & Blockers

- Waiting on Track 2 error state before the widget test is final.
