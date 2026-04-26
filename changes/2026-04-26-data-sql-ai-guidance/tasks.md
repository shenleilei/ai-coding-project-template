# Tasks

## 1. Planning Updates

- [x] 1.1 Capture the SQL and data-development domain-pack scope in change docs
  Files: `changes/2026-04-26-data-sql-ai-guidance/*`
  Verification: requirements and design define scope, exclusions, and source inspirations clearly

## 2. Domain Guide

- [x] 2.1 Add a durable SQL and data-development AI guide
  Files: `docs/DATA_SQL_AI_GUIDE.md`
  Verification: the guide covers context packaging, review focus, verification, and GitHub source references

## 3. GitHub AI Assets

- [x] 3.1 Add path-specific SQL and data-development instructions
  Files: `.github/instructions/sql-data.instructions.md`
  Verification: `rg -n '^applyTo:' .github/instructions/sql-data.instructions.md`

- [x] 3.2 Add SQL and data-development prompt starters
  Files: `.github/prompts/plan-data-sql-change.prompt.md`, `.github/prompts/review-data-sql-change.prompt.md`, `.github/prompts/write-data-quality-tests.prompt.md`
  Verification: `find .github/prompts -maxdepth 1 -name '*data*' -o -name '*sql*' | sort`

## 4. Knowledge Update

- [x] 4.1 Record accepted behavior for the SQL and data-development pack
  Files: `specs/current/data-sql-ai-guidance.md`, `README.md`, `docs/research-notes.md`
  Verification: accepted docs and discoverability docs describe the new pack consistently

## 5. Delivery Gates

- [x] 5.1 Run documentation consistency checks
  Verification: `git diff --check` and `rg -n "dbt-mcp|sqlfluff|sqlfmt|dbt-checkpoint|Recce|DataPilot|data contracts" docs/DATA_SQL_AI_GUIDE.md docs/research-notes.md`

- [x] 5.2 Review `DELIVERY_CHECKLIST.md`
  Verification: all applicable checklist items are satisfied for this documentation change

## 6. Review

- [x] 6.1 Run self-review using `REVIEW.md` from the whole-system perspective
  Verification: root workflow docs, prompt assets, and accepted specs remain aligned
