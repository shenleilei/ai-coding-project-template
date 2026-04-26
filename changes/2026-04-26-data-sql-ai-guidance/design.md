# Design

## Context

The current template has generic AI-coding workflow guidance, reusable prompt assets, and path-specific GitHub instruction files, but it does not include any domain pack for SQL or data-development work.

That leaves a gap for teams using AI in:

- analytics engineering
- dbt projects
- warehouse SQL modeling
- ETL or ELT pipelines
- data-quality or data-contract work

GitHub has several reusable source projects that point to stable patterns:

- `sqlfluff/sqlfluff` for SQL linting, dialect awareness, and templated SQL support
- `tconbeer/sqlfmt` for consistent SQL formatting and low-friction collaboration
- `dbt-labs/dbt-project-evaluator` for modeling, testing, documentation, structure, performance, and governance checks
- `dbt-checkpoint/dbt-checkpoint` for pre-commit and CI enforcement in dbt projects
- `dlt-hub/data_engineering_best_practices` for incremental extraction, retries, checkpoints, privacy, and contracts
- `dbt-labs/dbt-mcp` for giving AI agents project context from dbt artifacts and semantic metadata
- `AltimateAI/datapilot-cli` for project-health insights such as fanout, hard-coded references, and missing tests or docs
- `DataRecce/recce` for data-aware PR review and validation workflows

The template should capture these patterns without turning into a dbt-specific framework or requiring one data stack.

## Proposed Approach

Add an optional SQL and data-development domain pack with four parts:

1. A guide document under `docs/` that translates the GitHub sources into reusable AI-coding rules.
2. A dedicated `.github/instructions/sql-data.instructions.md` file for SQL, dbt, and data-modeling paths.
3. A small set of task-oriented prompt starters under `.github/prompts/`.
4. An accepted spec under `specs/current/` that records the domain-pack scope and workflow expectations.

The guide will emphasize:

- declaring dialect, platform, and templating context before editing
- preserving model grain, lineage, contracts, and metadata
- checking incremental, backfill, late-arriving-data, and retry behavior
- preferring lint, format, parse, compile, test, and artifact-aware review when the repository supports them
- treating data-quality review as more than syntax review

## Alternatives Considered

- Add only one README section with a few SQL bullets
  - Rejected because it would not give enough durable structure for prompts, instructions, and accepted behavior.
- Copy dbt-specific prompts and rules directly
  - Rejected because the template should remain usable for non-dbt SQL repositories.
- Put all SQL guidance into the existing `source-build.instructions.md`
  - Rejected because SQL and data-development work has enough domain-specific review and verification needs to justify a dedicated instruction file.

## Modules And Responsibilities

- `docs/DATA_SQL_AI_GUIDE.md`: durable domain guide with extracted best practices and source links.
- `.github/instructions/sql-data.instructions.md`: path-specific GitHub AI guidance for SQL/data files.
- `.github/prompts/plan-data-sql-change.prompt.md`: starter for planning non-trivial data or SQL changes.
- `.github/prompts/review-data-sql-change.prompt.md`: starter for whole-system review of SQL/data diffs.
- `.github/prompts/write-data-quality-tests.prompt.md`: starter for adding or improving data-quality tests.
- `specs/current/data-sql-ai-guidance.md`: accepted scope and workflow expectations for the domain pack.
- `README.md` and `docs/research-notes.md`: discoverability and source rationale.

## Data And State

- No runtime data changes.
- No schema changes in this template repository.
- Accepted documentation grows to include an optional SQL/data domain pack.

## Interfaces

- GitHub AI customization gains one additional path-specific instruction file and several SQL/data prompt starters.
- No external system integrations are added to this template.

## Failure Handling

- The guide will treat dbt manifests, catalogs, or semantic artifacts as preferred context when available, not mandatory for every repo.
- dbt-specific rules will be phrased conditionally so plain-SQL repositories can still use the pack.
- Source-project-specific tooling is referenced as inspiration, not as a mandatory dependency.

## Security Considerations

- The guidance will include data-sensitivity, privacy, and secret-handling reminders for AI-assisted data work.
- No secrets or credentials are added to the repository.

## Testing Strategy

- `git diff --check`
- `find .github/prompts -maxdepth 1 -name '*data*' -o -name '*sql*' | sort`
- `rg -n '^applyTo:' .github/instructions/sql-data.instructions.md`
- `rg -n "dbt-mcp|sqlfluff|sqlfmt|dbt-checkpoint|Recce|DataPilot|data contracts" docs/DATA_SQL_AI_GUIDE.md docs/research-notes.md`
- self-review against `REVIEW.md` and `DELIVERY_CHECKLIST.md`

## Observability

- Not applicable for this documentation-only change.

## Rollout Notes

- The domain pack is optional and does not change the root workflow hierarchy.
- Repositories that do not do SQL or data work can ignore these files.
