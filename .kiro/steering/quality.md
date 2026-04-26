---
inclusion: always
---

# Quality Context

Source of truth:

- `#[[file:PROJECT_STANDARD.md]]`
- `#[[file:REVIEW.md]]`

Working rules:

- Tests are completion gates for behavior-changing work.
- New or changed business logic requires unit tests.
- Boundary-changing work requires integration tests.
- Review is part of completion, not a postscript.
- Add regression tests for bugs when feasible.
- Prefer invariant-style checks for rules-heavy or algorithmic behavior.
