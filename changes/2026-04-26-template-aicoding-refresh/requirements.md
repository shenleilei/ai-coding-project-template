# Requirements

## Summary

Refresh the template's AI-coding workflow by extracting reusable, project-agnostic guidance from `/root/mediasoup-cpp` while keeping this template's root-level doc layout.

## Business Goal

Make the template more complete and less internally inconsistent so teams adopting it get aligned workflow docs, stronger review guidance, and ready-to-use GitHub prompt and instruction assets without inheriting `mediasoup-cpp`-specific assumptions.

## In Scope

- Strengthen generic review and delivery guidance using extracted `mediasoup-cpp` patterns.
- Add a supplemental prompting guide and reusable `.github/prompts/` and `.github/instructions/` assets adapted to root-level workflow docs.
- Fix stale `docs/aicoding` references and document the accepted AI-workflow asset layout for this template.

## Out Of Scope

- Moving the source-of-truth workflow docs from repo root into `docs/aicoding/`.
- Importing C++-, protocol-, RTP-, or `Aliyun`-specific rules unchanged.
- Adding repository-specific build or test commands that this template does not define.

## User Stories

### Story 1

As a team adopting this template
I want consistent root-level workflow docs and tool entrypoints
So that agents do not follow stale or conflicting paths

### Story 2

As a developer using Copilot, Codex, or Claude
I want reusable prompt starters and path-specific instruction files
So that common AI-assisted tasks are easier to start without inventing repo memory in chat

## Acceptance Criteria

### Requirement 1

The template SHALL keep `PROJECT_STANDARD.md`, `PLANS.md`, `REVIEW.md`, and `DELIVERY_CHECKLIST.md` as the primary shared workflow docs at repo root.

#### Scenario: Success path

- WHEN a tool-facing entrypoint or helper doc references workflow standards
- THEN it points to existing root-level files and not nonexistent `docs/aicoding/*` paths

#### Scenario: Failure path

- WHEN the AI-workflow asset layout changes
- THEN the accepted asset layout and helper docs are updated so stale paths are not left behind

### Requirement 2

The template SHALL include extracted review and delivery guidance that is generic enough for a multi-stack template.

#### Scenario: Success path

- WHEN review happens for non-trivial work
- THEN the docs require whole-system review, anti-anchoring, reviewability checks, and risk-appropriate verification coverage without assuming C++-specific tooling or protocols

#### Scenario: Failure path

- WHEN source guidance from `mediasoup-cpp` is project-specific
- THEN the template rewrites or excludes it instead of copying it verbatim

### Requirement 3

The template SHALL provide optional prompt and instruction assets for common AI-assisted workflows.

#### Scenario: Success path

- WHEN a developer uses GitHub prompt or instruction files
- THEN reusable assets exist for planning a structured change, whole-system review, regression-test writing, runtime explanation, docs work, tests and specs work, and source or build work

#### Scenario: Failure path

- WHEN these assets exist
- THEN they stay explicitly subordinate to the root workflow docs and do not create a competing source of truth

## Non-Functional Requirements

- Maintainability: added guidance must stay path-consistent and avoid duplicating the root workflow standards as a second durable source of truth.
- Compatibility: existing root entrypoints remain valid for adopters already using this template.
- Discoverability: developers can find prompt assets from the repository root and `.github/` surfaces without knowing `mediasoup-cpp` internals.

## Edge Cases

- Repositories that adopt this template may not use every `.github/prompts/` or `.github/instructions/` asset immediately.
- Future adopters may remove or rename prompt assets; helper docs must still describe them as optional rather than mandatory workflow sources.
- Some extracted review guidance is only applicable when the underlying risk exists; the wording must stay proportional rather than mandatory for every small change.

## Open Questions

- None.
