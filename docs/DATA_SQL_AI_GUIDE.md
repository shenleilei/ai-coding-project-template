# Data And SQL AI Guide

This guide supplements the repository's shared AI workflow docs for SQL, dbt, analytics engineering, and data-pipeline work.

It does not replace:

- `PROJECT_STANDARD.md`
- `PLANS.md`
- `REVIEW.md`
- `DELIVERY_CHECKLIST.md`
- active change docs under `changes/`
- accepted behavior in `specs/current/`

Use this guide when the work touches warehouse SQL, dbt models, data transformations, source declarations, data-quality checks, or pipeline logic.

## Scope

This guide is designed to be useful for:

- plain SQL repositories
- dbt projects
- analytics engineering teams
- batch or incremental ELT pipelines
- review workflows that need data-aware validation

It is intentionally not tied to one warehouse, one orchestrator, or one dbt package.

## Working Rules

### 1. Declare Context Before Editing

Before an agent writes or reviews SQL, make the following explicit:

- SQL dialect and platform: BigQuery, Snowflake, Postgres, Spark, Trino, DuckDB, or another dialect
- templating system: plain SQL, Jinja, dbt, or another layer
- unit of change: model, view, incremental pipeline, snapshot, source declaration, test, or macro
- expected grain: one row per what
- upstream and downstream dependencies
- whether `manifest.json`, `catalog.json`, schema files, or semantic metadata are available

This follows the direction of `sqlfluff/sqlfluff`, which is dialect-aware and templating-aware, and `dbt-labs/dbt-mcp`, which exists to give AI agents project context instead of asking them to infer it from isolated SQL text.

### 2. Prefer Project Context Over Naked SQL

When project metadata exists, feed it to the agent before large edits:

- model and source property files
- project config such as `dbt_project.yml` or equivalent
- compiled artifacts such as `manifest.json` and `catalog.json`
- ownership, freshness, contract, or semantic-layer metadata
- existing tests and lineage information

The strongest SQL assistance comes from project context, not from a single pasted query. `dbt-labs/dbt-mcp` and `AltimateAI/datapilot-cli` both reflect this pattern: they rely on project artifacts and metadata to surface better guidance.

### 3. Standardize Style Automatically

Do not spend review energy on hand-written formatting arguments if the repository supports an auto-formatter or linter.

Preferred pattern:

- formatter for stable layout
- linter for dialect-aware and templated SQL rules
- CI or pre-commit enforcement so the standards do not depend on reviewer memory

This is consistent with:

- `tconbeer/sqlfmt`, which emphasizes collaboration and workflow integration for dbt SQL
- `sqlfluff/sqlfluff`, which supports multiple dialects, Jinja templating, and dbt-aware linting
- `dbt-checkpoint/dbt-checkpoint`, which packages pre-commit and CI checks for dbt project quality

### 4. Preserve Grain, Lineage, And Contracts

AI-generated SQL must not treat a query as only syntax. Every change should preserve or intentionally update:

- model grain
- join cardinality
- deduplication assumptions
- null-handling behavior
- key definitions
- incremental predicates
- time windows and time-zone semantics
- contract fields, types, descriptions, and tests

If the grain changes, call it out explicitly in change docs, tests, and downstream impact notes.

This is aligned with `dbt-labs/dbt-project-evaluator`, which checks modeling, testing, documentation, structure, performance, and governance best practices, and with `AltimateAI/datapilot-cli`, which flags fanout, hard-coded references, and missing tests or docs.

### 5. Prefer Framework Abstractions Over Hard-Coded References

If the project uses abstractions such as `ref()`, `source()`, macros, or shared staging patterns, keep using them.

Avoid:

- hard-coded database and schema names when project abstractions exist
- parallel logic that bypasses shared macros or staging layers
- new object naming conventions that compete with the current ones

This is reinforced by `dbt-checkpoint/dbt-checkpoint`, which includes checks and fixer-style helpers around model properties and replacing raw table names with `source()` or `ref()` patterns in dbt contexts.

### 6. Treat Incremental And Pipeline Safety As First-Class

For data ingestion and incremental transformation work, review more than the happy path:

- idempotency on reruns
- late-arriving data behavior
- checkpointing or resumability
- retry and backoff behavior
- partition or pruning filters
- backfill safety
- local testability without heavy infrastructure when practical
- source-side error handling and silent failures
- rate limits, privacy, and consent boundaries for extracted data

These patterns are reflected in `dlt-hub/data_engineering_best_practices`, which calls out incremental pipelines, local testing, retries, checkpoints, contracts, privacy, and rate-limit handling.

### 7. Data Review Must Be Data-Aware

A SQL diff can look small while changing data semantics dramatically. Reviewers should check:

- whether joins create fanout or duplicate amplification
- whether filters accidentally drop or widen data
- whether nullable columns or default values changed meaning
- whether snapshots or incremental models preserve historical behavior
- whether cost or performance shifts are acceptable
- whether documentation and data tests were updated with the logic

This is also why `DataRecce/recce` focuses on data-aware PR review and validation instead of plain text diff inspection.

### 8. Verification Should Follow The Data Workflow

If the repository supports them, prefer verification in this order:

1. format
2. lint
3. parse or compile
4. unit or macro-level tests
5. model or data-quality tests
6. artifact-aware or PR-aware validation
7. targeted query sampling or smoke checks

`dbt-checkpoint/dbt-checkpoint` and `DataRecce/recce` both reinforce the idea that data review should be automated in commit hooks, CI, or PR validation instead of depending only on manual inspection.

## Recommended AI Review Checklist

For SQL and data-development changes, ask the agent to verify all relevant items below:

- What is the model or pipeline grain before and after the change?
- Could any join or union create fanout, dropped rows, or duplicate amplification?
- Are null semantics, default values, and time-zone rules unchanged or intentionally updated?
- If the logic is incremental, what happens on rerun, backfill, retry, and late-arriving data?
- Are hard-coded object references being introduced where project abstractions should be used?
- Do schema or property files still match the SQL behavior?
- Were tests, descriptions, freshness rules, or contracts added or updated where needed?
- If artifacts or lineage metadata exist, were they used as context instead of inferring from one file?
- Is there an easier-to-review change shape than a giant opaque query rewrite?
- If the change affects sensitive data, are privacy and access boundaries still correct?

## Recommended Prompt Inputs

When prompting an agent for SQL or data work, include as many of these as exist:

- the relevant `.sql` file
- the property or schema YAML file
- model descriptions and ownership metadata
- `dbt_project.yml`, package config, or repo conventions
- `manifest.json` and `catalog.json` when available
- the target dialect and warehouse
- expected grain and business definition
- existing tests and failing checks
- example input and output rows for the changed logic

## GitHub Source References

These GitHub repositories informed this domain guide:

- `sqlfluff/sqlfluff`: dialect-aware linting and templated SQL support
  - https://github.com/sqlfluff/sqlfluff
- `tconbeer/sqlfmt`: workflow-friendly SQL formatting for dbt SQL
  - https://github.com/tconbeer/sqlfmt
- `dbt-labs/dbt-project-evaluator`: modeling, testing, documentation, structure, performance, and governance checks
  - https://github.com/dbt-labs/dbt-project-evaluator
- `dbt-checkpoint/dbt-checkpoint`: pre-commit and CI hooks for dbt project quality
  - https://github.com/dbt-checkpoint/dbt-checkpoint
- `dlt-hub/data_engineering_best_practices`: incremental, local-testing, retry, checkpoint, privacy, and contract guidance
  - https://github.com/dlt-hub/data_engineering_best_practices
- `dbt-labs/dbt-mcp`: project-context tools for AI agents working with dbt
  - https://github.com/dbt-labs/dbt-mcp
- `AltimateAI/datapilot-cli`: project-health insights for SQL and dbt work
  - https://github.com/AltimateAI/datapilot-cli
- `DataRecce/recce`: data-aware PR validation and review workflows
  - https://github.com/DataRecce/recce
