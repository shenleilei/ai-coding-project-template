# Design

## Context

The current template keeps its workflow standards at the repository root, but one of its tool-facing entrypoints, `.github/copilot-instructions.md`, still points at nonexistent `docs/aicoding/*` files. That creates an immediate consistency problem for AI tools.

`/root/mediasoup-cpp` contains a richer set of AI-coding assets:

- stronger review and delivery guidance
- a supplemental prompting guide
- reusable `.github/prompts/` starters
- path-specific `.github/instructions/`

Those assets are useful, but they are not directly portable because that repository:

- stores its shared docs under `docs/aicoding/`
- includes project-specific guidance for C++, protocol-heavy code, and build mirrors
- includes repository-specific test-entrypoint assumptions

The template needs the generic value without inheriting the source repository's structure or stack-specific rules.

## Proposed Approach

Keep the current root-level workflow standards as the fixed source of truth and pull in only the reusable, multi-stack parts from `mediasoup-cpp`.

The change has four parts:

1. Fix path consistency in tool-facing entrypoints.
2. Strengthen `REVIEW.md` and `DELIVERY_CHECKLIST.md` with generic reviewability, anti-anchoring, and risk-coverage guidance.
3. Add a supplemental `docs/PROMPTING.md` and reusable GitHub prompt and instruction assets adapted to root-level references.
4. Record the accepted AI-workflow asset layout in `specs/current/` and surface it in `README.md`.

## Alternatives Considered

- Move the template into `docs/aicoding/` to match `mediasoup-cpp`
  - Rejected because the template already documents and exposes a root-level layout. Changing the structure would create churn for current adopters and is not required to capture the useful guidance.
- Copy `mediasoup-cpp` docs verbatim
  - Rejected because that would import stack-specific rules and stale paths that do not fit this repository.
- Fix only `.github/copilot-instructions.md`
  - Rejected because it would address the immediate path bug but would leave the template missing the reusable prompting assets and stronger generic review rules that the source repository already refined.

## Modules And Responsibilities

- `REVIEW.md`: define stronger whole-system review expectations while staying stack-agnostic.
- `DELIVERY_CHECKLIST.md`: enforce design-review, reviewability, and risk-appropriate verification gates.
- `.github/copilot-instructions.md` and `CLAUDE.md`: stay thin and point to the right shared docs.
- `docs/PROMPTING.md`: explain how to package context and use prompt assets without creating another source of truth.
- `.github/prompts/`: provide optional task-oriented prompt starters.
- `.github/instructions/`: provide optional path-specific guidance for docs, tests/specs, and source/build work.
- `README.md` and `specs/current/ai-workflow-assets.md`: document the accepted asset layout and discoverability surface.

## Data And State

- No runtime data or schema changes.
- The accepted repository workflow changes by adding new documentation and GitHub AI asset files.
- Root-level workflow-doc paths remain stable.

## Interfaces

- GitHub AI customization surfaces are extended with `.github/prompts/` and `.github/instructions/`.
- No external API or product interface changes.
- No dependency or package-manager changes.

## Failure Handling

- Helper docs are written to degrade safely: prompt and instruction assets are optional, while root workflow docs remain authoritative.
- Extracted guidance is rewritten when needed so stack-specific wording does not become a false universal rule in the template.
- The accepted spec captures the asset layout so future reorganizations have a durable update target.

## Security Considerations

- No auth, authz, or secret handling changes.
- The prompting guide explicitly warns against encoding secrets in prompt assets.

## Testing Strategy

- Documentation consistency check with `git diff --check`.
- Stale-path check with `rg -n "docs/aicoding" README.md AGENTS.md CLAUDE.md .github docs specs`.
- Prompt asset presence check with `find .github/prompts -maxdepth 1 -name '*.prompt.md' | sort`.
- Instruction asset wiring check with `rg -n '^applyTo:' .github/instructions`.
- Self-review against `REVIEW.md` and `DELIVERY_CHECKLIST.md`.

## Observability

- Not applicable for this documentation-only template change.

## Rollout Notes

- Backward compatibility is preserved because the existing root-level standards remain in place.
- Adopters that do not use GitHub prompt or instruction assets can ignore the new files.
- If a future reorganization moves the workflow docs, `specs/current/ai-workflow-assets.md` becomes the durable place to update the accepted layout.
