---
name: sdlc-break-tasks
description: Use when splitting an approved spec into dev tasks, estimating tasks, or checking the Ready for Dev gate. Each task is max 1 day of work.
---

# Spec → Tasks (Phase 3)

Break spec into tasks with enough information for a dev or Claude Code to work independently
without needing to ask follow-ups.

## Splitting Rules

1. Split by layer, in dependency order: new components for library →
   data layer (types, API client, mock, hooks) → page UI and states →
   validation / interaction logic → i18n and analytics → tests.
2. Shared logic (hooks, utils, currency format) is a `Shared` task, used by
   both web and mobile; UI splits into separate tasks per platform.
3. Each task covers at least one AC; each AC belongs to at least one task.
4. Specify dependencies between tasks to enable parallelization.
5. If task exceeds one day or diff is too large, split further.

## Task Template

```markdown
[TASK-<ID>-<number>] <Task name>
Spec: SPEC-<ID> §<section> · AC-<number>
Platform: Web | Mobile | Shared

Context: <what already exists>
Goal: <what to do, following which rules>
Reference: <design version + state, spec §, existing code>
Keep unchanged: <scope restrictions>

Acceptance criteria:
- [ ] AC-… <testable statement>
Out of scope: <work for other tasks>
Depends on: TASK-…
Estimate: XS | S | M (M is maximum, split if larger)
```

## Traceability Table (keep in `_feature.md` or Jira)

| AC | Task | Test case |
| --- | --- | --- |
| AC-03 | TASK-…-03 | TC-…-03a |

## Gate: Ready for Dev

- [ ] Every AC in spec has a task
- [ ] Each task has 4 parts: Context / Goal / Reference / Keep unchanged and AC
- [ ] Dependencies and estimates filled in
- [ ] `NEW` components have their own task, scheduled before tasks that use them
