# /agentswork_plan

**Purpose:** Gather context and produce a plan. Do not edit application code.

**Use when:** The user says "plan this", "design this", "how would you build
this", or the task is BIG and needs approval before code.

**Steps:**

1. Read the project `AGENTS.md`.
2. Read the MD docs relevant to the task (Context Sources). If a relevant doc
   exists, read it; if none exist, say so.
3. Scan the code chain: entry points, callers, tests, configs, generated files.
4. Triage: SMALL or BIG, risk Low/Medium/High.
5. Ask all blocking questions in one batch. Propose the solution.
6. Create or update `plans/YYYY-MM-DD_slug/PLAN.md` + `TRACK-N_name.md`.
   - SMALL: one track, one phase, 1–3 tasks.
   - BIG: multiple tracks and phases.
7. Fill Context Proof, assumptions, impact map, risk/rollback, verification,
   open questions.
8. Present the plan. Ask for approval. Record `Approved by user` when given.
9. Stop. No application code.

**Output:** Plan path, questions, approval request.

**Stop if:** No project `AGENTS.md` and no consent to set up; scope unclear; high
risk without a rollback note.
