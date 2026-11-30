# Project AGENTS.md — Spec

## Purpose

The project-level `AGENTS.md` makes the agent effective on THIS repository: what
the project is, which MD files provide context, the exact commands, known traps,
what has been learned, and where active plans live. It is also the project's
binding to the central brain. Read first in every session on this repo.

Location: `<repo-root>/AGENTS.md`. If the host reads a different project file
(`CLAUDE.md`, `GEMINI.md`, etc.), mirror the binding block there.

## Two Regions

1. **Managed binding block** — installed and refreshed by the skill's install/update
   module. Exactly one block per file:

```md
<!-- BEGIN: agents-work-protocol:brain v2 -->
...
<!-- END: agents-work-protocol:brain v2 -->
```

2. **Project-owned content** — everything outside the binding block: snapshot,
   context sources, commands, traps, conventions, lessons, workstyle, plans
   index. Project memory may sit inside `<!-- BEGIN: project-memory -->` …
   `<!-- END: project-memory -->` markers. The protocol never rewrites this region.

Older files may still contain `<!-- BEGIN: agents-work-protocol -->` …
`<!-- END: agents-work-protocol -->`. These are legacy blocks: treat their
content as project-owned, keep it, and migrate the markers to `project-memory`
only with explicit user consent.

## Host Mirrors

`AGENTS.md` is the primary project file. Some hosts read `CLAUDE.md`,
`GEMINI.md`, or a rules directory instead. For each host the user actually uses,
mirror the **same** binding block in that host's project file:

- One block per file; never two.
- Keep the block identical across mirrors.
- On update, refresh every mirror.
- Never rewrite the host file outside the block.

Verify the host's current file convention before writing; do not assume.

## When to Write/Update

- Enrollment (S3): inject the binding block; create or update project-owned content.
- After every task (T4): Plans Index line, Lessons, Workstyle entries.
- New project MD file enters orbit: add a context-source line immediately.
- User says "remember this": convert to the correct section format.
- Update module: refresh only the binding block and managed skill files.

## Rules

1. Additive merge: existing lines untouched; managed content stays inside the
   `:brain` markers. Conflicts → ask the user.
2. Context sources: ONE line per project MD file — `path — read when…`. No
   paragraphs.
3. The agent reads the context sources **relevant to the task**, not every file
   blindly. Relevant docs are mandatory; if none exist, say so.
4. This protocol consumes project documentation; it does not generate it. A
   dedicated docs skill owns project documentation.
5. Memory discipline per `memory.md` (format, caps, compaction rules).
6. Secrets: names and locations only, values nowhere.
7. Snapshot uses the user's own words from intake (Q2); do not paraphrase.
8. Paths: repo-relative only (`docs/INDEX.md`). Never write a file-URL link or
   a machine-specific absolute path. External references must be marked and
   verified.
9. Keep the always-loaded file lean: target ≤150 lines. Move depth into `docs/`
   and leave a one-line context source.
10. Commands must be exact and copied from the repo (manifests, scripts, CI).
    Never invent a command.
11. Traps must name generated files, lockfiles, legacy folders, and commands that
    should not be run.

## Template

Use `templates/project-agentsmd-template.md`.

## Extraction Guide (S3)

- **Snapshot**: stack from repo markers (lockfiles, manifests, configs); run/build/
  test from scripts sections; never invent undocumented commands. For a new
  project with no code yet, derive the snapshot from the user's descriptive MD.
- **Context sources**: scan the repo for `*.md` (any location, excluding build and
  secret paths). One line each with a "read when" trigger. Do not turn this into
  documentation.
- **Commands**: copy the exact lint/typecheck/build/test/run commands. Note the
  working directory and any required env vars by name.
- **Traps**: generated files, lockfiles, vendored code, legacy folders, dangerous
  commands, and files that must not be hand-edited.
- **Memory sections**: start empty with headers. Grow during T4 close-outs.
- **Plans Index**: empty table header; one row per plan (added at T2, marked Done
  at T4). The doctor can rebuild it from `plans/*/PLAN.md`.
- **Binding block**: copy the exact block from the template or let the install
  module inject it.

## Common Mistakes

- Turning context-source lines into descriptions of HOW to use a tool — the line
  says WHEN, not how.
- Writing "read all docs" instead of "read the relevant docs."
- Letting Lessons accumulate duplicates — propose compaction instead of appending
  forever.
- Writing secrets into Snapshot or Commands.
- Forgetting a host mirror when the project uses `CLAUDE.md`/`GEMINI.md`.
- Generating project documentation here — that belongs to the docs skill.
- Wrapping project-owned content inside the managed binding markers.
- Putting machine-specific absolute paths or file-URL links in the file.
- Removing a `project-memory` block or its content without consent.
- Inventing commands instead of copying them from the repo.
