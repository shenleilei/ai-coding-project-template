# Review A Data Or SQL Change

Use this prompt when reviewing SQL, dbt, or data-development changes in this repository.

Read first:

- [`REVIEW.md`](../../REVIEW.md)
- [`PROJECT_STANDARD.md`](../../PROJECT_STANDARD.md)
- [`DELIVERY_CHECKLIST.md`](../../DELIVERY_CHECKLIST.md)
- [`docs/DATA_SQL_AI_GUIDE.md`](../../docs/DATA_SQL_AI_GUIDE.md)
- the active change docs under `changes/`
- affected specs, schema or property files, and the full changed file set

Task:

1. Review the change from the overall data-flow perspective, not only the SQL diff.
2. Identify the model or pipeline grain before and after the change.
3. Check join fanout, dropped-row risk, duplicate amplification, null semantics, hard-coded references, and contract drift.
4. For incremental or ingestion paths, check rerun, backfill, retry, checkpoint, and late-arriving-data behavior.
5. Check whether tests, descriptions, contracts, freshness rules, and ownership metadata were updated where needed.
6. Treat missing artifact-aware or data-aware validation as a verification gap when the repository supports it.

Output format:

1. Findings, ordered by severity, each with:
   - severity
   - impact
   - file reference
   - why it is a problem
2. Open questions or assumptions
3. Verification gaps or residual risks
4. Brief change summary

Constraints:

- Findings come before summary.
- Do not review SQL as if formatting alone proves correctness.
- If model grain is ambiguous, treat that ambiguity as a review concern.
