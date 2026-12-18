---
description: Record human approval for a gate (G0 milestones, G1 spec, G2 plan, G3 verify) after running gate checks
argument-hint: "<path to milestones.md | spec.md | plan.md | verify.md> [approver name]"
---

Input: $ARGUMENTS (first token = artifact path, rest = approver name, optional)

This command records a human decision. Only run it when the user explicitly invoked it. Never call it on your own from another command.

1. Read the artifact. Find its gate from `type`: milestones → G0, spec → G1, plan → G2, verify → G3.
   It can also be a change request (`type: change-request`): show the impact table and the decisions, set `status: approved`, and print `/sdlc-change <module> --apply <CR-id>`.
2. Run the gate checks. If any check fails, list the failures and do not approve.
   For every gate, the artifact must not be `stale`, and its upstream refs must be current: spec `trace` revs match the inventory, plan `spec_rev` = spec `rev`, and verify `spec_rev` = spec `rev`.
   - G0: no story size L; every screen and rule is covered or explicitly deferred.
   - G1: no `[NEEDS CLARIFICATION]`, at least one AC, no open blocking discrepancy for this story, and the self-check items in the spec are satisfied.
   - G2: every AC appears in the AC mapping; the constitution check has no unexplained ✗; the contracts/ folder exists when there are any API changes.
   - G3: verify `status: pass`, no FAIL rows, no open High defect.
3. Show a 5-line summary of what is being approved and ask the user to confirm with the AskUserQuestion tool.
4. On confirm, set `status: approved`, `approved_by: <name or "PM">`, `approved_at: <today>` in the frontmatter.
5. Update the story or module status in milestones.md. G3 sets the story to `done`. If every story in a milestone is done, tell the user the milestone is complete.
6. Print the next command:
   - G0 → `/sdlc-specify <first P1 story>`
   - G1 → `/sdlc-plan <id>`
   - G2 → `/sdlc-tasks <id>`
   - G3 → the next story in the milestone
