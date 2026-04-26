# AI Workflow Assets

This spec defines the accepted workflow-doc and AI-tooling asset layout for this template.

## Core Workflow Standards

The repository SHALL keep these files at the repository root as the primary shared workflow standards:

- `PROJECT_STANDARD.md`
- `PLANS.md`
- `REVIEW.md`
- `DELIVERY_CHECKLIST.md`

These files are the durable source of truth for planning, review, delivery, and verification expectations.

## Tool-Facing Entry Points

The repository SHALL keep these entrypoints thin and aligned with the root workflow standards:

- `AGENTS.md`
- `CLAUDE.md`
- `.github/copilot-instructions.md`

These files may help tools discover the workflow, but they SHALL NOT become a second source of truth.

## Supplemental AI Workflow Assets

The repository MAY include supplemental AI-tooling assets, provided they remain subordinate to the root workflow standards:

- `docs/PROMPTING.md` for prompt-writing and context-packaging guidance
- `.github/prompts/*.prompt.md` for reusable task-oriented prompt starters
- `.github/instructions/*.instructions.md` for path-specific GitHub AI guidance

These assets SHALL stay optional and task-focused. They SHALL NOT encode hidden requirements, skip delivery gates, or conflict with the shared standards.

## Consistency Rules

- Path references in helper docs and prompt assets SHALL point to files that actually exist in the repository.
- Accepted changes to the AI-workflow asset layout SHALL update this spec and the discoverability docs that describe the layout.
- Project-specific guidance extracted from another repository SHALL be adapted or excluded when it does not generalize to this template.
