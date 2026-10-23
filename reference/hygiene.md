# Hygiene — safety rules

This protocol modifies two of the most-read files in a developer's setup and creates durable state (plans/). These rules keep that trustworthy.

## 1. Additive Only

- Never overwrite, delete, reorder, or reword existing content in ANY user file.
- Generated content lives inside marked blocks: `<!-- BEGIN: agents-work-protocol v1.1.0 -->` … `<!-- END: agents-work-protocol -->`.
- Existing file without markers? Insert blocks; touch nothing else. With markers? Update inside only.
- Removal of user content requires explicit request, quoted back before acting.

## 2. Conflicts

If existing rules contradict protocol defaults:

1. List each conflict concretely at S0/S2.
2. Ask which wins — user rules outrank protocol defaults.
3. Record outcome in the generated block header ("modified per user: …").

## 3. Secrets

- Never write secret VALUES anywhere: keys, tokens, passwords, connection strings.
- Names and locations are fine ("API key in `.env`, name `STRIPE_KEY`").
- Redact anything token-shaped before writing to plans or memories.

## 4. Resumption & Interruption Safety

Statuses update the moment reality changes, not end-of-session. See `planning.md` § Resumption Procedure for cold-start recovery. A session ending mid-phase is normal — this design absorbs it.

## 5. Scope Discipline

- Protocol edits: the two governing files (marked blocks), plans/ folders, CLAUDE.md mirrors.
- Does NOT edit source code except as user's task requires; never touches `.gitignore`, CI, or dependency locks for its own operation.
- This protocol assumes no specific tools, skills, plugins, or MCPs.

## 6. Collisions

- Plan folder name exists → suffix `-2`, `-3`.
- No writable config path detected → report what was skipped and why; never scatter fallback copies.
- Another protocol's sections in same file → keep blocks separate, ask user about precedence.

## 7. Human-Only Files

- Do not read or reference `README.md`, `Skills_Audit.md`, or other human-only files during task work.
- Do not scan build output or dependency directories.
