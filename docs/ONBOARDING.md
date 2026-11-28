# How to Onboard a New App

This guide explains how to enroll any new project into the centralized
`agents_work_protocol_skill` so every AI agent opening that project
automatically follows the Agents Work Protocol.

## How the central brain works

- `D:\Apps\Skills\agentswork\AGENTS.md` is the single central brain contract.
- Each project gets a small managed binding block inside its own `AGENTS.md`:
  `<!-- BEGIN: agents-work-protocol:brain v2 -->` … `<!-- END: agents-work-protocol:brain v2 -->`.
- The block points to `.agents/skills/agents_work_protocol_skill/AGENTS.md`.
  Because that folder is a junction to this repository, the project always reads
  the current central contract without copying it.
- Everything outside the binding block is project-owned. Enrollment injects and
  refreshes the block only; it never rewrites project content.
- The binding is a pointer, not a file junction. File junctions do not exist on
  Windows, and file symlinks/hardlinks would share or break content.
- **No global host file is required.** Do not create `~/.config/opencode/AGENTS.md`,
  `~/.claude/CLAUDE.md`, `~/.gemini/GEMINI.md`, or any other host-level file for
  this setup. The project binding is portable across OpenCode, Antigravity, Claude
  Code, Gemini CLI, and other hosts that read project files. A per-host file would
  drift and leave the other hosts on stale rules.

## Prerequisites

- Central skill source exists at `D:\Apps\Skills\agentswork`.
- The new app folder exists (e.g. `D:\Apps\Apps\myapp` or `D:\Apps\myapp`).
- PowerShell available. Admin not required (junctions are used as fallback).

## Option A - Use the enrollment script (preferred)

Run in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\enroll.ps1" `
  -ProjectPath "D:\Apps\Apps\myapp" `
  -ProjectId "myapp" `
  -Agents "all"
```

- Creates `.agents/skills/agents_work_protocol_skill` (symlink if possible).
- Injects or refreshes the managed `:brain v2` binding block in the project's
  root `AGENTS.md`; creates a minimal `AGENTS.md` if none exists.
- Audits the project file for broken links and machine-specific absolute paths.
- Adds an entry to `projects/registry.json`.
- Creates `projects/<id>/config.json`.
- Adds `.agents/skills/` to `.gitignore` if the project is a git repo.

If symlink creation fails with "Administrator privilege required", use Option B.

## Option B - Manual junction (no admin required)

1. Create the junction:

```powershell
cmd /c "mklink /J ""D:\Apps\Apps\myapp\.agents\skills\agents_work_protocol_skill"" ""D:\Apps\Skills\agentswork"""
```

2. Inject the brain binding block into the project's `AGENTS.md` (add it after
   the title; do not touch anything else):

```md
<!-- BEGIN: agents-work-protocol:brain v2 -->
## Agent Brain (managed - do not edit by hand)
Central brain: `.agents/skills/agents_work_protocol_skill/AGENTS.md`
Read order: this file -> central brain -> `SKILL.md` -> `INDEX.md` -> only the `reference/*.md` the task needs.
If the brain path is missing: STOP and ask the user to run `enroll.ps1`; do not improvise.
Fallback rules: read docs first; ask before coding; plan multi-file work; never overwrite user content; never write secrets.
Any `project-memory` blocks below are project-owned; leave them intact.
<!-- END: agents-work-protocol:brain v2 -->
```

3. Add a registry entry (edit `projects/registry.json`):

```json
{
  "id": "myapp",
  "path": "D:\\Apps\\Apps\\myapp",
  "agents": ["all"],
  "method": "symlink",
  "enrolled_at": "YYYY-MM-DD",
  "active": true
}
```

4. Create project config:

```powershell
New-Item -ItemType Directory -Path "D:\Apps\Skills\agentswork\projects\myapp" -Force
```

Write `projects/myapp/config.json`:

```json
{
  "project_id": "myapp",
  "project_path": "D:\\Apps\\Apps\\myapp",
  "notes": "Add project-specific skill overrides here",
  "custom_rules": []
}
```

5. Add to `.gitignore` (if git project):

```text
.agents/skills/
```

## Verify enrollment

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\status.ps1"
```

Expected: `Health: [OK] Symlink intact -> source` for the new app.

Run the deeper audit:

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\audit.ps1"
```

Expected: `[OK] binding v2` and `[OK] no broken links` for the new app.

## After onboarding

1. Open the project in your AI agent.
2. The agent discovers the skill via `.agents/skills/` and reads the binding block at the top of the project `AGENTS.md`. No host-level configuration is needed.
3. If the project has no `AGENTS.md`, create one from `templates/project-agentsmd-template.md` and keep project-owned content outside the managed block.
4. For new projects, provide a descriptive MD file first; the agent will plan, design flow in a loop, write track MDs, then build.

## Central updates (zero-drift)

- Edit files in `D:\Apps\Skills\agentswork`.
- Run `sync.ps1` to propagate to enrolled projects:

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\sync.ps1"
```

- `sync.ps1` refreshes only the `:brain v2` binding block in each project; project-owned content is never touched.
- Run `status.ps1` to check junction health.
- Run `audit.ps1` to check binding versions, broken links, absolute paths, and file size.

## Path policy

- Project-internal references must be repo-relative: `docs/INDEX.md`, not `file:///C:/Users/...`.
- Machine-specific absolute paths are allowed only for genuinely external resources and must be marked as external.
- Broken links are reported by `audit.ps1`; fix them by replacing the link with a relative path to the real file, or remove the reference if the target no longer exists.

## Unenroll

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\unenroll.ps1" -ProjectId "myapp"
```
