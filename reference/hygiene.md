# Hygiene — safety rules

This protocol modifies two of the most-read files in a developer's setup (global agents/rules file + repo AGENTS.md) and creates durable state (plans/). These rules keep that trustworthy.

## 1. Additive Only

- Never overwrite, delete, reorder, or reword existing content in ANY user file — including old AGENTS.md files, READMEs, notes, configs.
- Generated content always lives inside clearly marked blocks:
  `<!-- BEGIN: agents-work-protocol -->` … `<!-- END: agents-work-protocol -->`.
- Existing file without markers? Insert blocks; touch nothing else. File exists WITH our markers? Update inside them only.
- "Cleanup", "consolidation", or removal of user content requires explicit request from the user, quoted back before acting.

## 2. Conflicts

If existing rules contradict protocol defaults (e.g., their global file already mandates a different workflow):

1. List each conflict concretely at S0/S2.
2. Ask which wins per conflict — user rules outrank protocol defaults by definition.
3. Record the outcome in the generated block's header line ("modified per user: …") so future runs re-propose nothing.

## 3. Secrets

- Never write secret VALUES anywhere: keys, tokens, passwords, connection strings, keystores.
- Names and locations are fine ("API key in `.env`, name `STRIPE_KEY`").
- Plans and memories quote error messages carefully — redact anything token-shaped before writing it into a file.

## 4. Resumption & Interruption Safety

The system assumes sessions die unexpectedly:

- Statuses update the moment reality changes (task done, blocker hit), not end-of-session.
- Notes & Blockers capture think-first findings as they happen.
- Any AI resuming follows the cold-start procedure in `planning.md` § Resumption — reading files, never guessing state.
- A session ending mid-phase is a NORMAL event this design absorbs, not an exception to recover from.

## 5. Scope Discipline

- The protocol edits: the two governing files (marked blocks), plans/ folders, CLAUDE.md mirrors of appended lines.
- It does NOT edit source code except as the user's task requires, never touches `.gitignore`, CI configs, or dependency locks as part of its own operation.
- Tool/skill/MCP usage during tasks follows each tool's own safety model; the registry recommends, the user decides anything risky.

## 6. Collisions

- Plan folder name exists → suffix `-2`, `-3`.
- Target host has no writable config path detected → report exactly what was skipped and why; never scatter fallback copies.
- Another agent/protocol maintains competing sections in the same AGENTS.md → keep blocks strictly separate, ask the user about precedence rather than merging silently.
