# How to Onboard a New App

This guide explains how to enroll any new project into the centralized
`agents_work_protocol_skill` so every AI agent opening that project
automatically follows the Agents Work Protocol.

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
- Adds an entry to `projects/registry.json`.
- Creates `projects/<id>/config.json`.
- Adds `.agents/skills/` to `.gitignore` if the project is a git repo.

If symlink creation fails with "Administrator privilege required", use Option B.

## Option B - Manual junction (no admin required)

1. Create the junction:

```powershell
cmd /c "mklink /J ""D:\Apps\Apps\myapp\.agents\skills\agents_work_protocol_skill"" ""D:\Apps\Skills\agentswork"""
```

2. Add a registry entry (edit `projects/registry.json`):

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

3. Create project config:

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

4. Add to `.gitignore` (if git project):

```text
.agents/skills/
```

## Verify enrollment

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\status.ps1"
```

Expected: `Health: [OK] Symlink intact -> source` for the new app.

## After onboarding

1. Open the project in your AI agent.
2. The agent discovers the skill via `.agents/skills/`.
3. Run setup (S0-S4) to generate global and project `AGENTS.md`.
4. For new projects, provide a descriptive MD file first; the agent will plan, design flow in a loop, write track MDs, then build.

## Central updates (zero-drift)

- Edit files in `D:\Apps\Skills\agentswork`.
- Run `sync.ps1` to propagate to enrolled projects:

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\sync.ps1"
```

- Run `status.ps1` to check health.

## Unenroll

```powershell
powershell -ExecutionPolicy Bypass -File "D:\Apps\Skills\agentswork\scripts\unenroll.ps1" -ProjectId "myapp"
```
