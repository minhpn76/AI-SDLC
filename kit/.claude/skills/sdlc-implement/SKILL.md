---
name: sdlc-implement
description: Use when implementing a TASK file, opening a feature PR, or checking Definition of Done. One task = one branch = one PR.
---

# Implement (Phase 4)

## Conventions

- Branch: `feat/<ID>-<number>-<short-description>`
- Commit: Conventional Commits with task ID,
  e.g., `feat(transfer): validate amount range [TASK-TRF-01-03]`
- Missing or conflicting spec: record in spec's Open questions and ask owner,
  do not guess behavior.

## Working with Claude Code

1. Add task file and related spec files to context.
2. Ask for plan first, review plan before writing code.
3. Limit scope using the Keep unchanged section of the task.
4. Self-review entire diff before opening PR. Claude writes,
   dev remains responsible.

## PR Template

```markdown
## Task
TASK-… · SPEC-…

## What changed

## Acceptance criteria
- [x] AC-… ...

## Screenshots
Web / Mobile · relevant states

## Deviations from spec
(None / describe and link to discussion)
```

## Definition of Done

- [ ] Code satisfies all ACs of the task
- [ ] Lint, typecheck, unit tests pass on CI
- [ ] Text uses i18n keys, no hard-coded strings
- [ ] All states per spec (loading, error, empty…)
- [ ] Web and mobile screenshots attached to PR
- [ ] No sensitive data logged (account numbers, card numbers, tokens)
