---
description: Dashboard of modules, milestones, stories, gates and blockers
argument-hint: "[module-slug]"
---

Read-only. Do not modify files.

Input: $ARGUMENTS (optional module slug; default all modules under `docs/sdlc/modules/`)

For each module, read milestones.md, discrepancies.md, and the frontmatter of every story's spec/plan/tasks/verify.

Output (in the constitution's artifact language):

1. Module summary: track (A/B), number of stories by status, open blocking discrepancies.
2. Per milestone table:

| Story | Title | Layers | Spec (G1) | Plan (G2) | Tasks (done/total) | Verify (G3) | Next action |
|-------|-------|--------|-----------|-----------|--------------------|-------------|-------------|

Use ✅ approved, 🟡 draft/in-review, ⬜ not started, ⛔ blocked, ⚠️ gate override.

3. Blockers: blocking discrepancies, `[NEEDS CLARIFICATION]` counts, failed verifies, gate overrides.
4. "Việc của PM hôm nay": artifacts waiting for PM approval or answers, with the exact command to run for each.

Drift: use rev, not dates. Show `stale` artifacts, CRs that are not yet applied, and stories `on-hold`. Also hash the input files against the manifest. If any file changed, show "⚠️ Inputs đã thay đổi, chạy `/sdlc-change <module>`". For the full gap report, point the user to `/sdlc-trace`.
