---
description: Detect changes in design HTML / FSD / brief, diff against inventory, analyze impact on stories, specs, plans, tasks and milestones; apply after PM approval
argument-hint: "<module-slug> [--apply CR-NNN] [reason]"
---

Change management for a module whose inventory already exists. This is the only allowed way to change `inventory.md` after the first ingest.

Input: $ARGUMENTS

Mode A: detect and analyze (default). Read-only for everything except the new CR file.

1. Load the constitution, plus `inventory.md`, `milestones.md` and `discrepancies.md` for the module, and every story's spec/plan/tasks/verify frontmatter.
2. Compute the input diff. Hash every file in `_inputs/` with `shasum -a 256 <file> | cut -c1-12` and compare against the Source manifest. Classify each file as added / modified / removed / unchanged. If nothing changed and no reason was given, report "no change" and stop.
3. Re-extract only the changed files (use `sdlc-design-reader` for HTML) and diff the results against the current inventory items:
   - Screens: fields, components, states, interactions, navigation
   - Rules: wording and meaning, added or removed rules
   Classify every item change as `cosmetic`, `behavioral` or `structural` (definitions are in `docs/sdlc/_templates/change-request.md` §3). When unsure, choose the more severe class.
   If FSD and design changed in contradictory ways, add a new discrepancy proposal.
4. Impact analysis: find every story whose Screens/Rules refs or whose spec `trace` includes an affected item. For each story, use its status to decide the recommended handling (the rules are in template §4). For `in-progress` stories, also check `tasks.md` to list which done tasks are now invalid.
   Also check: new screens or rules not covered by any story (propose new stories), and stories whose items are all removed (propose deprecate).
5. Write `docs/sdlc/modules/<module>/changes/CR-<NNN>-<slug>.md` from the template with `status: draft`, numbering CRs sequentially per module.
6. Output to user:
   - Summary: X files changed, Y items changed (by class), Z stories impacted
   - The impact table, with the stories needing a PM decision listed first
   - Ask the PM to fill §8 Decision (or answer in chat). For in-progress stories, ask them to choose (a) update now or (b) finish the old spec and create a delta story. Use AskUserQuestion.
   - Next: `/sdlc-change <module> --apply CR-NNN`

Mode B: `--apply CR-NNN`. Requires the CR `status: approved` (set it when the PM confirms in chat, and record `approved_by` / `approved_at`).

1. inventory.md: update the changed items, bump each changed item's `Rev`, set removed items to `Status: removed` (never delete rows), update the Source manifest hashes and labels, bump the inventory `rev`, and add a Change history row.
2. milestones.md: apply the story map changes (add, split, deprecate, re-scope). Update the `ID@rev` refs only for `todo` stories. For other impacted stories, keep the old refs and set their status as decided (`on-hold`, or keep the status but mark the artifacts stale). Add a Change log row.
3. For each impacted story with artifacts:
   - `cosmetic` only: update the refs/`trace` in the spec without bumping the rev. No gate is reopened.
   - `behavioral`/`structural`: set `status: stale` on the spec and on every downstream artifact (plan, tasks, verify). Do not rewrite the spec content here. `/sdlc-specify <id>` will update it and bump its rev.
   - Delta stories (decision b): create the new story row `<ID>-CR<NNN>` linked to the original, with status `todo`.
4. Add any new discrepancies to discrepancies.md.
5. Fill the CR's Apply log and set `status: applied`.
6. Output: the list of stale artifacts and, per story, the exact next command (for example, `/sdlc-specify ORD-US-01` to refresh the spec to rev 2).

Rules:
- Never edit source code in this command.
- Never move a `done` story back. Changes to finished work always become delta stories.
- Every change must be traceable from input file → inventory item@rev → story → artifact rev.
