# /agentswork_doctor

**Purpose:** Check the health of the skill installation and the plans folder.

**Use when:** Setup feels wrong, after an update, before a long task, or the user
says "doctor", "health check", "is the skill installed".

**Steps:**

1. Check the skill folder exists at
   `.agents/skills/agents_work_protocol_skill/`.
2. Check `VERSION` matches the binding/central brain version.
3. Check exactly one `:brain v2` block in the project `AGENTS.md`; path resolves.
4. Check project `AGENTS.md` sections: Snapshot, Context Sources, Commands, Traps,
   Plans Index.
5. Check plans: every folder has `PLAN.md`; a `PLAN.md`-only folder is a valid
   legacy/mini plan (WARN, not FAIL). Otherwise expect at least one `TRACK-N`.
   Statuses are from the fixed set; find stale plans and orphan index rows.
6. Check `projects/installed.json` has an entry for this project.
7. Check no absolute paths, secrets, or dead script names in project files.
8. Report a table: OK / WARN / FAIL + the fix for each.

**Output:** Health table and fixes.

**Stop if:** A FAIL blocks safe work; report and ask before repairing.
