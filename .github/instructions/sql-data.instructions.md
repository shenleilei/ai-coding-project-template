---
applyTo: "**/*.sql,models/**/*.yml,models/**/*.yaml,snapshots/**/*.sql,snapshots/**/*.yml,snapshots/**/*.yaml,macros/**/*.sql,seeds/**/*.yml,seeds/**/*.yaml,seeds/**/*.csv,dbt_project.yml,packages.yml,profiles.yml"
---

For SQL, dbt, and data-development files:

- Identify the SQL dialect, platform, and templating layer before editing.
- Make the model or pipeline grain explicit and call out any grain change in the docs and tests.
- Prefer project abstractions such as `ref()`, `source()`, shared macros, and existing staging patterns over hard-coded object names when those abstractions exist.
- Review join fanout, duplicate amplification, null semantics, incremental predicates, backfill behavior, late-arriving data, and time-zone rules instead of checking syntax alone.
- Update schema, property, contract, freshness, description, and ownership metadata when behavior changes.
- Prefer small, explainable SQL rewrites over giant opaque query replacements when the same behavior can be implemented more locally.
- If the repo has format, lint, parse, compile, data-test, or artifact-validation entrypoints, run the applicable ones before calling the work complete.
- Treat privacy, secrets, and data-sensitivity constraints as part of the change, not as an afterthought.
