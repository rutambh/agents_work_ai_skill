# UI Standards — responsive, overflow-safe, age-friendly

## Purpose

UI must work on any screen and be usable by a 5-year-old and an 80-year-old.
These rules are non-optional for every screen. Use this file as the verification
checklist for UI tasks and record the result in the plan's Verification section.

## Responsive (no overflow)

- No fixed widths for text containers. Use the stack's flex/expand/wrap
  equivalents (for example `Expanded`, `Flexible`, `Wrap` in Flutter); never a
  fixed-width box around text.
- Text overflow: max lines + ellipsis (or the stack's equivalent); respect the
  user's text scale; keep readable minimum sizes.
- Use layout breakpoints: mobile <600, tablet 600–1024, desktop >1024.
- Spacing from theme tokens, not magic numbers.
- Dialogs and sheets scroll internally; content must never push off-screen.
- Add a responsive contract test (or the stack's equivalent) verifying no
  overflow at 3 screen sizes and text scales 1.0/1.3/2.0.

## Age-Friendly (5 and 80)

- Plain language in labels/buttons/errors; no jargon; icon + label, not icon alone.
- One primary action per screen; clear "what next"; progress indicators for
  multi-step flows.
- Touch targets ≥48dp (or the platform equivalent); high contrast ≥4.5:1;
  generous spacing; readable fonts (≥16sp body, or the platform equivalent).
- Confirm destructive actions; provide undo where possible; never lose user data
  silently.
- Error messages state what happened and what to do next (not stack traces).
- Flows max ~3 steps; back/cancel available at any point.

## Common Mistakes

- Fixed pixel widths causing text clipping on small screens.
- Icon-only buttons with no label.
- Dense screens with multiple competing primary actions.
