---
description: Write spec.md for one user story (WHAT/WHY, acceptance criteria, states, edge cases)
argument-hint: "<story-id> [extra notes]"
---

Write the spec for a single story.

Input: $ARGUMENTS (first token = story ID, e.g. ORD-US-01)

Preconditions:
- Read `docs/sdlc/constitution.md`.
- Find the story row in `docs/sdlc/modules/*/milestones.md`. If not found, stop.
- Gate G0: `milestones.md` must have `status: approved`. If not, stop and tell the user to approve it, unless the input contains `--force`, in which case continue and add `gate_override: G0` to the spec frontmatter.
- If the story is `blocked` by an open discrepancy, stop and list it.

Steps:

1. Create `docs/sdlc/modules/<module>/stories/<story-id>-<slug>/spec.md` from `docs/sdlc/_templates/spec.md` with `rev: 1`.
   If it already exists, this is a revision (usually after `/sdlc-change` marked it `stale`):
   - Read the applied CRs that affect this story, and update only the sections those changes touch.
   - If the spec was ever approved, bump `rev`, set `status: in-review`, and add a Revision history row (CR, what changed, AC affected).
   - List the AC that were added, changed or removed so plan/tasks can be refreshed precisely.
2. Gather inputs only for this story: its SCR rows + HTML files, its BR rules, related interactions, resolved discrepancies, and brief clarifications.
3. Fill the spec:
   - Screens table: exact HTML path per screen and every required state.
   - Functional requirements: "Hệ thống PHẢI…" style, each traced to a rule.
   - Acceptance criteria: Given/When/Then. Cover each FR, each state (empty/error/no-permission), and each business rule boundary (min/max, invalid input). Each AC must be testable by a machine or by a clear manual check.
   - Edge cases, logical data fields, NFRs.
   - Out of scope: list nearby features that belong to other stories (name their IDs).
4. If anything is unclear, use `[NEEDS CLARIFICATION: ...]` (max 5). Don't guess on scope, permissions, or data.
5. Self-check before saving, and fix any failures:
   - [ ] No framework, library, or code structure mentioned
   - [ ] Every FR covered by at least one AC
   - [ ] Every screen state in inventory has an AC or explicit N/A
   - [ ] Every AC is testable and unambiguous
   - [ ] Scope boundaries name neighboring stories
6. Set the frontmatter `trace` to every SCR/BR item used, with the current inventory rev (`SCR-ORD-01@2`). Copy the same refs into the story row in `milestones.md`.
7. Update story status to `spec` in `milestones.md`. For a revision of a story that was already past `spec`, keep its status but mention that downstream artifacts are stale.

Output to user: AC count, open clarifications, and next step (`/sdlc-clarify <id>` if any are open, otherwise `/sdlc-approve <spec path>`).
