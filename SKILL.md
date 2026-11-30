---
name: agents-work-protocol
version: 2.2.0
description: Use when starting any coding task or feature in any project — before implementation begins; when the user asks to set up or update a project-level AGENTS.md, plan a multi-file implementation, resume interrupted work from a plans folder, or capture lessons after finishing work; and whenever AGENTS.md references this protocol.
---

# Agents Work Protocol

## Overview

A universal way-of-working protocol for AI coding agents. A central brain
(`AGENTS.md`) anchors every enrolled project through a small managed binding
block in the project-level `AGENTS.md`, so universal rules have one source. It
then enforces working discipline: relevant context before code, triage before
ceremony, plan before scale, chains before files.

A global per-host `AGENTS.md` is optional and usually skipped in multi-host
setups; the project binding is portable.

**Core principle:** work like a senior developer. Read the relevant docs, ask
until clear, classify size and risk, plan multi-file changes as chains, build
with think-first loops, verify with evidence, and leave enough status and memory
that any AI resumes instantly.

This skill governs **how the agent works**. It does not generate project
documentation (use a docs skill) and assumes no specific tools, plugins, or MCPs.

## When to Use

- A coding task arrives and no governing `AGENTS.md` is loaded yet.
- The user asks to set up, generate, or update any AGENTS.md / way-of-working file.
- A task touches more than one file/area and no plan exists yet.

Do NOT use for pure Q&A, reading/explaining code without changing it, or one-off scripts.

## Hard Rules

The 13 non-negotiables live in `AGENTS.md` §3. Read them first. Skill-specific
operating rules:

1. **Plan format is fixed:** `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`;
   legacy `PLAN.md`-only folders remain valid. Statuses: `[ ]` pending, `[~]` in
   progress, `[x]` done, `[!]` blocked, `[-]` dropped. Do not invent variants.
2. **Small tasks get a mini plan:** one track, one phase, 1–3 tasks. Big tasks
   get a full plan with all impacted areas.
3. **Context Proof is mandatory:** in `PLAN.md`, list docs read, docs skipped
   (why), code areas scanned, and the impact chain. If a relevant doc exists,
   read it; if none, say so.
4. **Approval is recorded:** `Approved by user: YYYY-MM-DD — "quote"`. No
   approval = no build.
5. **Verify with evidence:** record command, result, and date. No bare checkboxes.
6. **Stop triggers:** deleting data, auth/payments, new dependency, CI/secrets,
   editing outside the impact map, two failed verification attempts, or three
   no-new-info rounds.
7. **Scope gate:** no new file/area until it is added to the impact map.
8. **Update safety:** back up, diff, and check the manifest before overwriting an
   installed skill.
9. **Human-only files:** this skill repo's `README.md`, `docs/`, `projects/`, and
   `scripts/` are not task context. In an enrolled project, `docs/` is context.
10. **No host assumptions:** commands are portable specs; map them to the host's
    command system or use trigger phrases.

## Reference Map

| You need to… | Open |
|---|---|
| Central brain contract | `AGENTS.md` |
| Index of all skill MDs | `INDEX.md` |
| Setup or per-task flow | `reference/workflow.md` |
| Optional global AGENTS.md | `reference/global-agentsmd.md` |
| Generate/update project AGENTS.md | `reference/project-agentsmd.md` |
| Create/resume a plan | `reference/planning.md` |
| Build safely across files | `reference/build-loop.md` |
| Lessons, fixes, workstyle | `reference/memory.md` |
| Safety, additivity, secrets | `reference/hygiene.md` |
| Project structure | `reference/project-structure.md` |
| UI rules | `reference/ui-standards.md` |
| Command specs | `commands/INDEX.md` |
| Worked examples | `examples/INDEX.md` |

## Token Discipline

- Generated `AGENTS.md` files load every session: central brain ≤140 lines;
  project file ≤150 lines; project memory ≤20 lines/section.
- Read `INDEX.md` first; open only the `reference/*`, `templates/*`, or
  `commands/*` the task needs.
- Context: read the project `AGENTS.md`, the relevant MD docs, and the code chain.
  Do not read every file blindly; do not skip relevant docs.
- Plans: one line per task, statuses inline, no narrative.
- Do not load this skill repo's `README.md` or `docs/` during task work.

## Commands

Portable specs live in `commands/`. Hosts can map them to slash commands or use
trigger phrases; all commands use the `agentswork_` namespace.

| Command | Use when | Output |
|---|---|---|
| `/agentswork_plan` (alias `/agentswork_planandbuild`) | Context + plan only | `PLAN.md` + tracks, approval request |
| `/agentswork_build` (alias `/agentswork_contextgatherandbuild`) | Execute an approved plan | Code, evidence, statuses |
| `/agentswork_fix` | Small bug | Mini plan + fix + evidence |
| `/agentswork_resume` | Continue interrupted work | Current state, next action |
| `/agentswork_verify` | Run checks | Evidence log, pass/fail |
| `/agentswork_review` | Self-review changes | Findings by severity |
| `/agentswork_close` | Finish a task | Statuses, index, memory, report |
| `/agentswork_doctor` | Check install/plan health | OK/WARN/FAIL table |
| `/agentswork_update` | Update installed skill | Backup, diff, new version |
| `/agentswork_remember` | Capture a lesson | One-line memory entry |
| `/agentswork_handoff` | Stop mid-task | Resume Here block |
| `/agentswork_help` | List commands | Command table |

## Install & Update

### Direct project install (no junctions)

1. Copy runtime files into `<project>/.agents/skills/agents_work_protocol_skill/`:
   `AGENTS.md`, `SKILL.md`, `INDEX.md`, `LICENSE`, `CHANGELOG.md`, `VERSION`,
   `MANIFEST.sha256`, `reference/`, `templates/`, `commands/`, `examples/`.
   Do not copy `README.md`, `docs/`, `projects/`, or `scripts/`.
2. Inject or refresh exactly one `<!-- BEGIN: agents-work-protocol:brain v2 -->`
   … `<!-- END: agents-work-protocol:brain v2 -->` block in `<project>/AGENTS.md`.
   Create a minimal `AGENTS.md` if missing; never overwrite project content.
3. Mirror the same block in `CLAUDE.md`, `GEMINI.md`, or another host project
   file only if that host does not read `AGENTS.md`. One block per file.
4. Add `.agents/skills/` to `<project>/.gitignore` if it is a git repo. This is
   the one allowed `.gitignore` edit; record it in the install report. The
   binding block tells the agent to reinstall if the folder is missing.
5. Record `{ "path": "<project>", "type": "project", "version": "<VERSION>",
   "updatedAt": "<ISO-date>" }` in `projects/installed.json`.

### Standalone install (no project)

1. Copy the same runtime files into the host's global skills directory.
2. Record `{ "path": "<global-skill-dir>", "type": "standalone", "version":
   "<VERSION>", "updatedAt": "<ISO-date>" }` in `projects/installed.json`.

### Update

1. Compare the target's `VERSION` with this repo's `VERSION`.
2. Back up the target skill folder to
   `.agents/skills/.backup/agents_work_protocol_skill-<old-version>-<timestamp>/`.
3. Compare `MANIFEST.sha256` with the installed files. If a file was modified
   locally, list it and ask before overwriting. Hashes assume LF line endings;
   the repo's `.gitattributes` keeps them stable across platforms.
4. Show a short diff/file list, then overwrite only the managed skill folder
   and refresh the `:brain v2` block and any host mirrors. Never touch `plans/`
   or project-owned `AGENTS.md` content.
5. Update `version` and `updatedAt` in `projects/installed.json`.
6. Print the `CHANGELOG.md` summary between old and new versions.
7. Keep the backup until the user confirms the update.
