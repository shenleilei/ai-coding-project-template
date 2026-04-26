# Requirements

## Summary

Add a data-development and SQL-oriented AI-coding guidance pack to the template, based on reusable GitHub sources and adapted for multi-stack repositories.

## Business Goal

Help teams using AI for SQL, dbt, analytics engineering, and data-pipeline work start from better defaults: richer context packaging, safer review focus, and stronger verification expectations for data changes.

## In Scope

- Add a dedicated SQL and data-development AI guide with GitHub-source references.
- Add optional GitHub prompt starters and path-specific instruction files for SQL, dbt, and data-modeling work.
- Record accepted behavior for this domain pack in `specs/current/`.
- Update discoverability docs so adopters can find and tailor the new pack.

## Out Of Scope

- Making the template dbt-only or warehouse-specific.
- Adding executable SQL lint, compile, or dbt commands that this repository does not implement.
- Importing vendor- or repo-specific rules unchanged from source repositories.

## User Stories

### Story 1

As a team using AI on SQL or dbt projects
I want domain-specific repo guidance
So that AI agents consider grain, contracts, tests, incremental logic, and lineage instead of treating SQL as generic text

### Story 2

As a reviewer of data-modeling or pipeline changes
I want reusable prompts and review rules
So that fanout, duplicates, null semantics, backfill safety, and documentation gaps are checked consistently

## Acceptance Criteria

### Requirement 1

The repository SHALL provide a dedicated guide for AI-assisted SQL and data-development work.

#### Scenario: Success path

- WHEN a developer or agent works on `.sql`, dbt, or data-modeling changes
- THEN a repository guide exists that explains required context, common failure modes, and verification expectations for that domain

#### Scenario: Failure path

- WHEN source material from GitHub is too tool-specific or vendor-specific
- THEN the template adapts or excludes it instead of copying it verbatim

### Requirement 2

The repository SHALL provide optional GitHub prompt and instruction assets for SQL and data-development work.

#### Scenario: Success path

- WHEN a developer uses GitHub prompts or path-specific instructions
- THEN the repository provides assets for planning, reviewing, and test-focused SQL or data changes

#### Scenario: Failure path

- WHEN those assets exist
- THEN they remain subordinate to the root workflow standards and do not invent hidden delivery requirements

### Requirement 3

The repository SHALL document the accepted scope and boundaries of the SQL and data-development domain pack.

#### Scenario: Success path

- WHEN future maintainers inspect the accepted specs
- THEN they can see what files make up the domain pack and what workflow expectations it adds

#### Scenario: Failure path

- WHEN the domain pack changes later
- THEN accepted specs and discoverability docs are updated together so stale references are not left behind

## Non-Functional Requirements

- Maintainability: the data-development pack must stay optional and reusable across warehouses, orchestration stacks, and analytics engineering setups.
- Compatibility: root workflow standards remain the primary source of truth.
- Traceability: the guide should record which GitHub sources inspired the extracted practices.

## Edge Cases

- Some adopters will use plain SQL without dbt; the guidance must not assume dbt macros always exist.
- Some adopters will use templated SQL; the guidance must require the dialect, templating system, and project metadata to be explicit before editing.
- Some data repositories will not have compile or manifest artifacts locally; the guidance must describe those as preferred context when available, not as hard prerequisites.

## Open Questions

- None.
