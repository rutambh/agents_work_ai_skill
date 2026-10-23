# Project Structure — standard layout

## Purpose

A professional, predictable folder structure so chain development is easy to understand and navigate. Apply on new projects or when reorganizing.

## Canonical Tree

```
project/
├── AGENTS.md (CLAUDE.md just `@AGENTS.md`)
├── README.md
├── docs/
│   ├── INDEX.md                 # where to look
│   ├── overview.md product.md architecture.md
│   ├── database.md ui.md environment.md permissions.md
│   ├── decisions.md bugs.md improvements.md   (append-only)
│   ├── structure/INDEX.md + one md per screen/area
│   └── phases/ (or plans/)
├── plans/                       # big tasks: PLAN.md + TRACK-N_*.md
├── src/ or lib/                 # feature-first
│   ├── core/ (theme, utils, widgets, router)
│   └── features/<feature>/{data,domain,presentation}
├── test/ (mirror of features)
└── .agents/skills/ (enrolled skill, gitignored)
```

## Rules

- One doc = one topic; one feature = one folder with data/domain/presentation.
- `docs/INDEX.md` (or `docs/structure/INDEX.md`) is the single navigation entry; read it first when unsure.
- `plans/` lives at the root of the target package; cross-package work goes at repo root.
- Do not invent folders the stack does not use; adapt names to the stack (lib/, src/, app/).
- Keep generated/agent-work MD files in `docs/` only when the agent needs them; project documentation ownership stays with the docs skill.
