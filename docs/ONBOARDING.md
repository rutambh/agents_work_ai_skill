# How to Onboard a New App

This guide explains how to enroll a project into `agents-work-protocol` so every
AI agent opening that project follows the same way of working.

## How the central brain works

- This repository's `AGENTS.md` is the single central brain contract.
- Each project gets a small managed binding block inside its own `AGENTS.md`:
  `<!-- BEGIN: agents-work-protocol:brain v2 -->` …
  `<!-- END: agents-work-protocol:brain v2 -->`.
- The block points to `.agents/skills/agents_work_protocol_skill/AGENTS.md`.
  That folder is a **copy** of the runtime files, not a junction or symlink.
- Everything outside the binding block is project-owned. The install/update
  module injects and refreshes the block only; it never rewrites project content.
- No global host file is required. The project binding is portable across hosts
  that read project files. A per-host global file is optional and only for
  single-host setups.

## Prerequisites

- This skill repository is available locally (clone or copy).
- The target project folder exists.
- The project has, or will get, a root `AGENTS.md`.

No admin rights, junctions, symlinks, or PowerShell setup are required.

## Install into a project

Open the target project in your AI agent and say:

> Install `agents-work-protocol` for this project.

The AI will:

1. Copy the runtime files into
   `<project>/.agents/skills/agents_work_protocol_skill/`:
   `AGENTS.md`, `SKILL.md`, `INDEX.md`, `LICENSE`, `CHANGELOG.md`, `VERSION`,
   `MANIFEST.sha256`, `reference/`, `templates/`, `commands/`, `examples/`.
2. Inject or refresh exactly one `:brain v2` binding block in the project
   `AGENTS.md`; create a minimal `AGENTS.md` if none exists.
3. Add `.agents/skills/` to `.gitignore` if the project is a git repo. This is
   the one allowed `.gitignore` edit. The binding block tells the agent to
   reinstall if the folder is missing after a fresh clone.
4. Record the project in `projects/installed.json` (gitignored).

Do **not** copy `README.md`, `docs/`, `projects/`, or `scripts/` into the project.
They are human/operator files for this skill repository.

## Binding block

The project `AGENTS.md` should contain exactly one block like this:

```md
<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*` the task needs.
If the brain path is missing: STOP and ask the user to install/update `agents-work-protocol`; do not improvise.
Fallback rules: read relevant docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->
```

Hosts that read `CLAUDE.md`, `GEMINI.md`, or another project file get the same
block mirrored there. One block per file, identical across mirrors.

## Project-owned content

Outside the block, fill the template sections:

- **Project Snapshot** — core idea in the owner's words, stack, run/build/test,
  out of scope.
- **Context Sources** — one line per project MD file: `path — read when…`.
- **Commands** — exact install/lint/typecheck/build/test/run commands.
- **Traps** — generated files, lockfiles, legacy folders, dangerous commands.
- **Key Conventions & Constraints** — project rules and gotchas.
- **Lessons & Common Fixes** — one line per lesson.
- **User Workstyle** — one line per preference.
- **Plans Index** — one row per plan.

Use `templates/project-agentsmd-template.md`.

## Verify enrollment

Ask your AI:

> Doctor the `agents-work-protocol` install for this project.

Expected: skill folder present, `VERSION` matches, one `:brain v2` block, binding
path resolves, project sections present, no absolute paths or dead script names.

## Update

After pulling a newer version of this repository, tell your AI:

> Update `agents-work-protocol`.

The AI compares `VERSION`, backs up the installed skill folder, checks
`MANIFEST.sha256` for local edits, shows a diff, overwrites only the managed
skill files, binding block, and host mirrors, updates `projects/installed.json`,
and prints the changelog.

## Path policy

- Project-internal references must be repo-relative: `docs/INDEX.md`, not a
  machine-specific absolute path.
- Machine-specific absolute paths are allowed only for genuinely external
  resources and must be marked as external.
- Do not put secrets in `AGENTS.md`, plans, or memory. Names and locations only.

## Uninstall

Ask your AI to remove the skill with your consent. It should:

1. Remove `.agents/skills/agents_work_protocol_skill/`.
2. Remove the `:brain v2` block from `AGENTS.md` (and mirrors).
3. Remove the `installed.json` entry.
4. Leave `plans/` and all project-owned content intact.

## Notes

- Existing `PLAN.md` + `TRACK-N` plans and `PLAN.md`-only folders remain valid.
  There is no migration step.
- Folder names such as `2026-10-29-ci-storage` remain valid even though the
  canonical pattern is `YYYY-MM-DD_slug`.
- `.agents/skills/` is gitignored; a fresh clone needs the install/update step.
