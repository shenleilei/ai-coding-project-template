# Data SQL AI Guidance

This spec defines the accepted SQL and data-development domain pack for this template.

## Purpose

The repository MAY include an optional SQL and data-development AI guidance pack for teams working with:

- warehouse SQL
- dbt
- analytics engineering
- ETL or ELT pipelines
- data-quality and data-contract workflows

This domain pack supplements the root workflow standards. It SHALL NOT replace them.

## Domain-Pack Files

When the SQL/data domain pack is present, it SHALL use these files:

- `docs/DATA_SQL_AI_GUIDE.md`
- `.github/instructions/sql-data.instructions.md`
- `.github/prompts/plan-data-sql-change.prompt.md`
- `.github/prompts/review-data-sql-change.prompt.md`
- `.github/prompts/write-data-quality-tests.prompt.md`

Additional SQL/data assets MAY be added later, but accepted discoverability docs and helper references must be updated together.

## Workflow Expectations

For SQL and data-development work, the domain pack SHALL require or encourage all of the following when applicable:

- explicit dialect, platform, and templating context
- explicit model or pipeline grain
- review of join fanout, duplicates, null semantics, and contract drift
- consideration of incremental, rerun, backfill, retry, checkpoint, and late-arriving-data behavior
- use of project metadata and artifacts when available, such as schema files, manifests, catalogs, or lineage metadata
- verification beyond formatting alone, including lint, parse, compile, test, or artifact-aware review if the repository supports them

## Boundaries

- The domain pack SHALL stay warehouse-agnostic and stack-agnostic at the template level.
- dbt-specific or tool-specific examples MAY appear, but they must be presented as conditional patterns rather than mandatory universal behavior.
- The pack SHALL remain subordinate to `PROJECT_STANDARD.md`, `PLANS.md`, `REVIEW.md`, and `DELIVERY_CHECKLIST.md`.
