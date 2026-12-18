---
description: Execute tasks.md phase by phase, delegating to layer-aware implementer agents, with build/test after each task
argument-hint: "<story-id> [task range e.g. T010-T021 | phase 3]"
---

Input: $ARGUMENTS (story ID, optional task range or phase)

Preconditions:
- Load constitution, spec, plan, contracts/, tasks.md for the story.
- Gate G2: plan `status: approved` (or `gate_override` already recorded).
- Freshness: if any of spec/plan/tasks is `stale`, if `plan.spec_rev` ≠ `spec.rev`, if `tasks.plan_rev` ≠ `plan.rev`, or if the story is `on-hold`, stop. Report which artifact is outdated and the command that refreshes it.
- Ensure you are on branch `feat/<story-id>-<slug>` in each affected repo. Create it if missing. Never work on main/master.

Execution:

1. Pick the next unchecked tasks in dependency order (respect the phase order and the Dependencies section).
2. For each task, delegate to the `sdlc-implementer` agent with a self-contained brief:
   - Task line (ID, layer, AC), target files
   - The relevant AC text from spec, the relevant plan section, and the contract excerpt
   - The HTML design ref for UI tasks
   - Build/test/lint commands for that layer from the constitution
   Run `[P]` tasks in parallel (multiple agent calls in one message) only when they share no files.
3. After each agent returns, check its result yourself: run the layer's build + tests. If they fail, send the agent back with the error output once. If it still fails, stop and report.
4. Tick the task in tasks.md and add a `↳ evidence:` line (tests run, result, commit hash if committed).
5. Commit per task or per phase, using `<story-id>: <T-id> <message>`, and only if the user has allowed commits in this session. If not, leave changes staged and say so.
6. Update tasks.md `status: in-progress` and the story status `in-progress` in milestones.md.

Stop conditions (stop and report to the user):
- A task requires changing the spec or contract. Write the needed change down, don't make it.
- The same failure happens twice.
- A finished phase, when no range was given and the phase is large. Give a checkpoint summary and ask whether to continue.

When all tasks are done: set tasks.md `status: done`, story status `verify`, next step `/sdlc-verify <id>`.
