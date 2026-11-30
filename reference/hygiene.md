# Hygiene — safety rules

This protocol modifies the files a developer reads most and creates durable state
(`plans/`). These rules keep that trustworthy.

## 1. Additive Only

- Never overwrite, delete, reorder, or reword existing content in ANY user file.
- Generated content lives inside marked blocks:
  `<!-- BEGIN: agents-work-protocol:brain v2 -->` … `<!-- END: agents-work-protocol:brain v2 -->`
  for projects, and `:global v2` for optional global files.
- Existing file without markers? Insert blocks; touch nothing else. With markers?
  Update inside only.
- Removal of user content requires explicit request, quoted back before acting.

## 2. Conflicts

If existing rules contradict protocol defaults:

1. List each conflict concretely at S0/S2.
2. Ask which wins — user rules outrank protocol defaults.
3. Record the outcome in the generated block header ("modified per user: …").

## 3. Secrets

- Never write secret VALUES anywhere: keys, tokens, passwords, connection strings.
- Names and locations are fine ("API key in `.env`, name `STRIPE_KEY`").
- Redact anything token-shaped before writing to plans or memories.
- Do not log secrets, tokens, or real user data in tests or evidence.

## 4. Resumption & Interruption Safety

Statuses update the moment reality changes, not end-of-session. See
`planning.md` § Resumption Procedure for cold-start recovery. On interruption,
write a `Resume Here` block before stopping. A session ending mid-phase is
normal — this design absorbs it.

## 5. Scope Discipline

- Protocol edits: managed skill files, marked binding blocks, `plans/` folders,
  host mirror blocks, and the one-time `.gitignore` install line.
- Does NOT edit source code except as the user's task requires.
- Does NOT touch CI, dependency locks, or deploy config for its own operation.
- This protocol assumes no specific tools, skills, plugins, or MCPs.
- A new file/area outside the Impact Map requires a plan update first.

## 6. Collisions

- Plan folder name exists → suffix `-2`, `-3`.
- No writable config path detected → report what was skipped and why; never
  scatter fallback copies.
- Another protocol's sections in the same file → keep blocks separate, ask the
  user about precedence.

## 7. Human-Only Files

- This skill repo's `README.md`, `docs/`, `projects/`, and `scripts/` are
  human/operator files; do not read or reference them during task work.
- In an enrolled project, `docs/` is context: read the relevant files, not all of
  them blindly.
- Do not scan build output or dependency directories.

## 8. Git Safety

- Check `git status` before editing. If the user has uncommitted changes, do not
  revert, overwrite, or "clean" them.
- Do not commit unless the user asks.
- If committing is requested, one phase per commit with a clear message.
- Never rewrite history, force-push, or delete branches without explicit consent.

## 9. Destructive Actions

Stop and ask before:

- Deleting or migrating data.
- Changing auth, payments, permissions, or secrets.
- Adding a dependency.
- Touching CI/CD, environment variables, or deploy config.
- Running a destructive shell command (`rm -rf`, `git reset --hard`, database
  drops, mass renames).

## 10. Update Safety

- Back up the installed skill folder before overwriting.
- Compare `MANIFEST.sha256`; list locally modified files and ask before replacing.
- Show a short diff/file list.
- Keep the backup until the user confirms.
- Never touch `plans/` or project-owned `AGENTS.md` content during update.
- Include the MIT `LICENSE` in every runtime copy.
