# Project AGENTS.md — Spec

## Purpose

The project-level AGENTS.md is what makes the agent effective on THIS repository: what the project is (user's words), which tools apply here (registry), what has already been learned (memory), and where active plans live (plans index). It is read first in every session on this repo.

Location: `<repo-root>/AGENTS.md`. If the project uses `CLAUDE.md` as well, mirror appended lines there append-only — never rewrite it.

## When to Write/Update It

- Setup path S3 (create + initial registry detection).
- After every task (T4): Plans Index line, Lessons, Workstyle entries.
- Whenever a new skill/MCP/plugin/doc enters the project's orbit: add its registry line immediately.
- User asks "remember this": convert to the correct memory section format.

## Rules

1. Additive merge: if an AGENTS.md exists, keep every existing line untouched; insert protocol sections marked with begin/end comments. Existing conflicting rules → ask the user which wins.
2. Registry discipline: ONE line per item — `name — what it provides / when to reach for it`. No paragraphs. This file is the index; the tool itself holds the details.
3. Memory discipline: one line per entry, format `[area] symptom/context → root cause → fix` (lessons) or plain one-liner (workstyle). Cap each memory section around ~20 lines; when it overflows, propose compaction to the user — entries are never pruned without explicit consent.
4. Secrets: names and locations only, values nowhere.
5. Snapshot uses the user's own words from intake (Q2); do not paraphrase into marketing copy.

## Template

```markdown
# <project-name> — Agent Context

<!-- BEGIN: agents-work-protocol -->
Maintained by agents-work-protocol. Sections between markers are protocol-managed;
everything outside them is yours.

## Project Snapshot
Core idea (owner's words): "<intake Q2 answer>"
Stack: <detected markers — language, framework, package manager>
Run/build/test: <commands discovered from manifests, else "not yet documented">
Out of scope: <explicitly excluded areas, if any>

## Registry
Skills/MCPs/plugins/docs available for THIS project — one line each:

| Name | Type | Provides / when to use |
|---|---|---|
| <name> | skill | <one line> |
| <name> | mcp | <one line> |
| <name> | plugin | <one line> |
| docs/<file>.md | doc | <one line — read when…> |

## Lessons & Common Fixes
[area] symptom → root cause → fix

## User Workstyle
<one-liners about how this user works on THIS project>

## Plans Index
| Date | Task (plans/ folder) | Tracks | Status |
|---|---|---|---|
<!-- END: agents-work-protocol -->
```

## Extraction Guide (S3)

Fill the template from evidence:

- **Snapshot**: stack from repo markers (lockfiles, manifests, configs); run/build/test commands from scripts sections; never invent commands that are not defined somewhere.
- **Registry**: scan the host skills folders, MCP configs, plugin manifests visible in the environment; plus obvious project docs (README, docs/*.md). If nothing found, write one line: "_none detected — re-scan when tools change_".
- **Memory sections**: start empty with headers intact. They grow during T4 close-outs.
- **Plans Index**: empty table header; one row added per big task (T2 creation, T4 completion).

## Common Mistakes

- Turning registry lines into descriptions of HOW to use a tool — the line says WHEN to open it, not how.
- Letting Lessons accumulate duplicates ("fix applied twice, recorded four times") — propose compaction instead of silently appending forever.
- Writing secrets into Snapshot or Run commands (`.env` VALUES, tokens).
- Forgetting the CLAUDE.md mirror when the project clearly relies on one — the agent that reads CLAUDE.md only will miss everything.
