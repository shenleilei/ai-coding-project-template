# AI Coding Project Template

This template packages a practical, tool-agnostic workflow for AI-assisted software delivery.

It combines five ideas:

- Spec-first delivery for non-trivial work
- Persistent project memory for coding agents
- Small, verifiable implementation tasks
- Test-gated completion with explicit delivery constraints
- Living source-of-truth specs for accepted behavior

## Directory Layout

```text
.
|-- AGENTS.md
|-- CLAUDE.md
|-- REVIEW.md
|-- PLANS.md
|-- PROJECT_STANDARD.md
|-- DELIVERY_CHECKLIST.md
|-- .github/
|   |-- copilot-instructions.md
|   |-- instructions/
|   |   |-- docs.instructions.md
|   |   |-- sql-data.instructions.md
|   |   |-- source-build.instructions.md
|   |   `-- tests.instructions.md
|   `-- prompts/
|       |-- explain-runtime-flow.prompt.md
|       |-- plan-data-sql-change.prompt.md
|       |-- plan-structured-change.prompt.md
|       |-- review-data-sql-change.prompt.md
|       |-- review-whole-system.prompt.md
|       |-- write-data-quality-tests.prompt.md
|       `-- write-regression-test.prompt.md
|-- .kiro/
|   `-- steering/
|       |-- engineering.md
|       |-- product.md
|       `-- quality.md
|-- changes/
|   |-- README.md
|   `-- _templates/
|       |-- bugfix/
|       |   |-- bugfix.md
|       |   |-- design.md
|       |   `-- tasks.md
|       `-- feature/
|           |-- design.md
|           |-- requirements.md
|           `-- tasks.md
|-- docs/
|   |-- DATA_SQL_AI_GUIDE.md
|   |-- PROMPTING.md
|   `-- research-notes.md
`-- specs/
    `-- current/
        |-- README.md
        |-- ai-workflow-assets.md
        `-- data-sql-ai-guidance.md
```

## Recommended Workflow

1. Put long-lived project instructions in `PROJECT_STANDARD.md`.
2. Define execution behavior in `PLANS.md`.
3. Define review behavior in `REVIEW.md`.
4. Mirror only the minimum needed in `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, `.github/instructions/`, `.github/prompts/`, and `.kiro/steering/`.
5. For non-trivial work, create a change folder under `changes/`.
6. Write requirements first, then design, then executable tasks.
7. Create or update the execution plan if the work is non-trivial.
8. Implement one task at a time and verify each task.
9. Do not call the work done until unit tests, integration tests, required checks, and self-review pass.
10. When behavior is accepted, update `specs/current/` and archive the change folder.

`docs/PROMPTING.md` and the GitHub prompt or instruction assets are optional helpers. They support the workflow but do not replace the root standards.

If your repository does SQL, dbt, or data-pipeline work, the optional data domain pack under `docs/DATA_SQL_AI_GUIDE.md`, `.github/prompts/`, and `.github/instructions/sql-data.instructions.md` gives better defaults for grain, contracts, lineage, and data-quality review.

## When To Use A Change Folder

Use a change folder if any of the following is true:

- The change affects more than one module or service
- The change modifies APIs, schemas, permissions, or state transitions
- The change has meaningful product or operational risk
- The change needs team review before coding
- The expected behavior is not already obvious from existing specs

Skip the formal change folder only for tiny, local, low-risk edits.

## Non-Negotiable Delivery Gates

Behavior-changing work is not complete until all applicable gates pass:

- New or changed business logic has unit tests covering normal, edge, and failure paths
- Cross-module, cross-service, API, database, queue, or workflow changes have integration tests
- Bugfixes have regression coverage for the original failure
- Lint, type-check, and build checks pass if the repository uses them
- The change has been reviewed against `REVIEW.md` from the whole-system perspective
- Accepted behavior and operational notes are documented

Use [DELIVERY_CHECKLIST.md](DELIVERY_CHECKLIST.md) as the pre-merge checklist.

## Adoption

1. Copy this directory into the root of a repository.
2. Tailor `PROJECT_STANDARD.md` to your stack and release process.
3. Tailor `PLANS.md` to your planning and execution preferences.
4. Tailor `REVIEW.md` to your review culture and risk profile.
5. Keep `AGENTS.md`, `CLAUDE.md`, and `.github/copilot-instructions.md` thin and aligned with the standard.
6. Tailor `docs/PROMPTING.md`, `.github/prompts/`, and `.github/instructions/` only if you want task-specific AI helpers.
7. If the repo does SQL, dbt, or data-pipeline work, tailor `docs/DATA_SQL_AI_GUIDE.md` and the SQL/data prompt pack to your stack.
8. Tailor `DELIVERY_CHECKLIST.md` to your CI and release gates.
9. Add domain specs to `specs/current/`.
10. Start all medium and large work in `changes/`.
