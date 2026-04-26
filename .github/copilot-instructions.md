# Copilot Repository Instructions

Primary workflow docs live at the repository root.

- `PROJECT_STANDARD.md` is the source of truth for project workflow and quality gates.
- `REVIEW.md` defines how review and self-review should be performed.
- `PLANS.md` defines how to create and maintain execution plans for non-trivial work.
- `DELIVERY_CHECKLIST.md` defines the pre-merge or pre-handoff delivery gate.
- `docs/PROMPTING.md` is a supplemental prompt-writing and context-packaging guide.
- `docs/DATA_SQL_AI_GUIDE.md` is a supplemental guide for SQL, dbt, and data-development work when the repository uses that stack.
- `AGENTS.md` contains the repository entrypoint for agent instructions.
- `.github/instructions/*.instructions.md` provides optional path-specific guidance.
- `.github/prompts/*.prompt.md` provides optional reusable task starters.
- For non-trivial work, use a change folder under `changes/` with requirements or bugfix, design, and tasks.
- Do not treat code generation as completion; required tests and delivery gates still apply.
- Keep instructions here thin to avoid conflicts with other instruction files.
