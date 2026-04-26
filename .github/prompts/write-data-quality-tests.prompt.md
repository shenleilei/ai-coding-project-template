# Write Data Quality Tests

Use this prompt when SQL or data-development work needs stronger regression or quality coverage.

Read first:

- [`PROJECT_STANDARD.md`](../../PROJECT_STANDARD.md)
- [`REVIEW.md`](../../REVIEW.md)
- [`docs/DATA_SQL_AI_GUIDE.md`](../../docs/DATA_SQL_AI_GUIDE.md)
- the active change docs under `changes/`
- the affected SQL files and nearby schema or property files
- the current tests, checks, or artifact-validation workflow if one exists

Task:

1. Identify the protected behavior, including grain and contract assumptions.
2. Add or update targeted tests for duplicates, null handling, accepted values, relationships, freshness, or custom business rules as appropriate.
3. If the logic is incremental or ingestion-related, cover rerun, backfill, late-data, or retry-sensitive behavior where practical.
4. Keep test names and assertions explicit about the protected behavior and failure mode.

Output format:

1. Protected behavior
2. Files and test cases to add or update
3. Why those tests cover the risk
4. Verification commands or checks

Constraints:

- Do not weaken or delete coverage just to make the change pass unless the accepted behavior changed.
- Prefer tests close to the affected model or contract.
- Update schema, property, or accepted spec docs if the behavior contract changed.
