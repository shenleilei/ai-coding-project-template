# Plan A Data Or SQL Change

Use this prompt for non-trivial SQL, dbt, analytics engineering, or data-pipeline work in this repository.

Read first:

- [`PROJECT_STANDARD.md`](../../PROJECT_STANDARD.md)
- [`PLANS.md`](../../PLANS.md)
- [`REVIEW.md`](../../REVIEW.md)
- [`docs/DATA_SQL_AI_GUIDE.md`](../../docs/DATA_SQL_AI_GUIDE.md)
- the relevant file under `specs/current/`
- the active change folder under `changes/`, or create one if the work is non-trivial and no change folder exists yet

Task:

1. Classify the work as Quick Task or Structured Change.
2. Identify the SQL dialect, platform, templating layer, and unit of change.
3. State the current and target grain of the affected model, query, or pipeline.
4. Create or update `requirements.md` or `bugfix.md`, `design.md`, and `tasks.md` before major edits if the work is non-trivial.
5. Produce an execution plan that includes tests, compile or parse checks, and any contract or artifact-aware validation the repo supports.
6. Call out incremental, backfill, retry, late-data, and privacy concerns when they are relevant.

Output format:

1. Classification
2. Active change folder
3. Context: dialect, platform, templating, grain
4. Key requirements or bug intent
5. Execution plan
6. Verification plan
7. Immediate next implementation step

Constraints:

- Do not infer SQL behavior from one file when schema, property, manifest, or lineage context exists.
- Do not invent warehouse-specific behavior that is not documented.
- Treat fanout, duplicates, null semantics, and incremental safety as first-class review items.
