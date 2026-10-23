# Project AGENTS.md — Spec

## Purpose

The project-level AGENTS.md makes the agent effective on THIS repository: what the project is, which project MD files/documents provide context, what has been learned, and where active plans live. Read first in every session on this repo.

Location: `<repo-root>/AGENTS.md`. If project uses `CLAUDE.md`, mirror appended lines there append-only — never rewrite it.

## When to Write/Update

- Setup path S3 (create + initial context-source detection).
- After every task (T4): Plans Index line, Lessons, Workstyle entries.
- New project MD file enters orbit: add a context-source line immediately.
- User says "remember this": convert to correct section format.

## Rules

1. Additive merge: existing lines untouched; protocol sections in marked blocks. Conflicts → ask user.
2. Context sources: ONE line per project MD file — `path — read when…`. No paragraphs.
3. The agent reads ALL context sources for understanding; docs may be stale — code is truth.
4. This protocol consumes project documentation; it does not generate it. A dedicated docs skill owns project documentation.
5. Memory discipline per `memory.md` (format, caps, compaction rules).
6. Secrets: names and locations only, values nowhere.
7. Snapshot uses user's own words from intake (Q2); do not paraphrase.

## Template

Use the template at `templates/project-agentsmd-template.md`.

## Extraction Guide (S3)

Fill the template from evidence:

- **Snapshot**: stack from repo markers (lockfiles, manifests, configs); run/build/test from scripts sections; never invent undocumented commands. For a new project with no code yet, derive snapshot from the user's descriptive MD file. For a new project with no code yet, derive snapshot from the user's descriptive MD file.
- **Context sources**: scan the repo for `*.md` in any location (excluding build/ and secret paths). One line each with a "read when" trigger. The agent reads ALL of them; docs may be stale - code is truth. For a new project, the user's descriptive MD file is the primary context source. Nothing found → write: "_none detected — re-scan when docs change_".
- **Memory sections**: start empty with headers. Grow during T4 close-outs.
- **Plans Index**: empty table header; one row per big task (added at T2, marked Done at T4).

## Common Mistakes

- Turning context-source lines into descriptions of HOW to use a tool — the line says WHEN, not how.
- Letting Lessons accumulate duplicates — propose compaction instead of appending forever.
- Writing secrets into Snapshot or Run commands.
- Forgetting CLAUDE.md mirror when the project relies on one.
- Generating project documentation here — that belongs to the docs skill.


