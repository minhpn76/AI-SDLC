---
description: Break an approved plan into small, layer-tagged, AC-traced tasks with dependencies
argument-hint: "<story-id>"
---

Input: $ARGUMENTS (story ID)

Preconditions:
- Load spec.md and plan.md for `docs/sdlc/modules/*/stories/<id>*/`.
- Gate G2: plan must be `status: approved`. Otherwise stop, unless `--force` (then add `gate_override: G2` to frontmatter).

Steps:

1. Create `tasks.md` from `docs/sdlc/_templates/tasks.md`. Remove phases for layers this story does not touch.
2. Generate tasks in this order: setup → contracts/foundation → per-layer (test task before implementation task for each business rule) → integration/E2E → polish (a11y, design conformance).
3. Each task:
   - Has an ID (T001...), a layer tag, an AC tag where relevant, and target file path(s).
   - Is small: one AI session, touching about 3–5 files. Split anything bigger.
   - Gets the `[P]` mark only if it touches no file that another open task also touches and has no unfinished dependency.
4. Fill the Coverage table. Every AC needs at least one implementation task and one test task. Every contract endpoint needs a BE task and a consumer task (FE/MOBILE) when a client layer exists.
5. Set `plan_rev` to the plan's `rev`, `status: ready`, and the story status to `tasks` in milestones.md.

Regenerating after a change (tasks is `stale` or `plan_rev` ≠ plan `rev`):
- Keep finished tasks that are still valid, and keep their evidence.
- For finished tasks the change invalidates, mark them `- [~] T0xx ... ↳ invalidated by CR-NNN` and add replacement tasks.
- Add new tasks for the new or changed AC under a phase named "Change CR-NNN". Number them T5xx.

Output to user: number of tasks per layer, parallel groups, and next step: `/sdlc-analyze <id>` (recommended), then `/sdlc-implement <id>`.
