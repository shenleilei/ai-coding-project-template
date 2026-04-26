# Tasks

## 1. Planning Updates

- [x] 1.1 Capture the extraction scope and exclusions in change docs
  Files: `changes/2026-04-26-template-aicoding-refresh/*`
  Verification: requirements and design clearly separate generic template guidance from `mediasoup-cpp`-specific rules

## 2. Core Documentation Updates

- [x] 2.1 Refresh the core workflow and helper entrypoints
  Files: `REVIEW.md`, `DELIVERY_CHECKLIST.md`, `.github/copilot-instructions.md`, `CLAUDE.md`, `README.md`
  Verification: helper files point at existing root-level workflow docs and document the new prompt and instruction assets accurately

## 3. Prompting Assets

- [x] 3.1 Add the supplemental prompting guide and reusable GitHub prompt starters
  Files: `docs/PROMPTING.md`, `.github/prompts/*.prompt.md`
  Verification: `find .github/prompts -maxdepth 1 -name '*.prompt.md' | sort`

- [x] 3.2 Add path-specific GitHub instruction files
  Files: `.github/instructions/*.instructions.md`
  Verification: `rg -n '^applyTo:' .github/instructions`

## 4. Knowledge Update

- [x] 4.1 Record the accepted AI-workflow asset layout and supporting rationale
  Files: `specs/current/ai-workflow-assets.md`, `docs/research-notes.md`
  Verification: accepted docs describe root-level standards plus optional prompt and instruction assets without stale `docs/aicoding` references

## 5. Delivery Gates

- [x] 5.1 Run documentation consistency checks
  Verification: `git diff --check` and `rg -n "docs/aicoding" README.md AGENTS.md CLAUDE.md .github docs specs`

- [x] 5.2 Review `DELIVERY_CHECKLIST.md`
  Verification: all applicable checklist items are satisfied for this documentation change

## 6. Review

- [x] 6.1 Run self-review using `REVIEW.md` from the whole-system perspective
  Verification: changed standards, helper docs, prompt assets, and accepted specs are consistent
