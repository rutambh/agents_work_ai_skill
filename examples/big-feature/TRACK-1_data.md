# Track 1: Data and export — Add CSV export

**Status:** `[x]`

## Phase 1: Mapper and exporter

- [x] Task 1.1 — Add `Session.toCsvRow()` with escaped fields
- [x] Task 1.2 — Add `CsvExporter` that reads sessions and writes a temp file
- [x] Task 1.3 — Return the file path to the caller

## Phase Details

- Issue: No export path exists.
- What to fix: map sessions to CSV rows, write a UTF-8 temp file, return its path.
- Where to fix: `lib/features/sessions/data/csv_exporter.dart`,
  `lib/features/sessions/domain/session.dart`.
- Dependent changes: history controller and UI.
- Docs to update: `docs/database.md` (CSV columns).

## Verification

- [x] `flutter test test/csv_exporter_test.dart` → 8 passed (2026-11-28)
- [x] manual check: exported file opens in a spreadsheet with correct columns
  (2026-11-28)

## Notes & Blockers

- Reused the existing `CsvCodec`; no new dependency.
