# Project Structure — standard layout

## Purpose

A professional, predictable folder structure so chain development is easy to
understand and navigate. Apply on new projects or when reorganizing.

## Canonical Tree

```
project/
├── AGENTS.md (host mirrors: CLAUDE.md, GEMINI.md, etc. only if needed)
├── README.md
├── docs/
│   ├── INDEX.md                 # where to look
│   ├── overview.md product.md architecture.md
│   ├── database.md ui.md environment.md permissions.md
│   ├── decisions.md bugs.md improvements.md   (append-only)
│   └── structure/INDEX.md + one md per screen/area
├── plans/
│   ├── YYYY-MM-DD_slug/
│   │   ├── PLAN.md
│   │   └── TRACK-N_name.md
│   └── archive/                 # old Done plans, moved with consent
├── src/ or lib/                 # feature-first
│   ├── core/ (theme, utils, widgets, router)
│   └── features/<feature>/{data,domain,presentation}
├── test/ (mirror of features)
└── .agents/skills/ (installed skill; gitignored, reinstall if missing)
```

## Rules

- One doc = one topic; one feature = one folder with data/domain/presentation.
- `docs/INDEX.md` (or `docs/structure/INDEX.md`) is the single navigation entry;
  read it first when unsure.
- `plans/` lives at the root of the target package; cross-package work goes at
  the repo root. Canonical plan format is `PLAN.md` + `TRACK-N_name.md`.
- Do not invent folders the stack does not use; adapt names to the stack
  (`lib/`, `src/`, `app/`).
- Keep generated/agent-work MD files in `docs/` only when the agent needs them;
  project documentation ownership stays with the docs skill.
- `.agents/skills/` is gitignored by the install. The project `AGENTS.md` binding
  block tells the agent to reinstall/update if the folder is missing.
- `AGENTS.md` should list exact Commands and Traps (generated files, lockfiles,
  legacy folders, dangerous commands).
- Archive old Done plans under `plans/archive/` with user consent; keep the Plans
  Index row marked `Archived`.
