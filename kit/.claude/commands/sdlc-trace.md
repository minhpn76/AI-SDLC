---
description: Read-only gap and drift report across inputs ↔ inventory ↔ stories ↔ spec ↔ plan ↔ tasks ↔ verify
argument-hint: "[module-slug] [story-id]"
---

Read-only. Do not modify files.

Input: $ARGUMENTS (optional module, optional story ID to narrow the scope)

Load the module's inventory, milestones, discrepancies and changes/, and each story's artifacts (frontmatter plus the sections needed below).

Check each link in the chain and report the gaps:

| # | Link | Gap / drift to detect |
|---|------|-----------------------|
| 1 | inputs → inventory | File hash differs from the manifest (input changed and no CR yet); files in `_inputs/` missing from the manifest; manifest rows whose file is gone |
| 2 | inventory → stories | Active SCR/BR not in any story and not deferred; story refs to removed items; story ref `@rev` lower than the current inventory rev (an unhandled change) |
| 3 | story → spec | Story past `todo` but has no spec; spec `trace` item@rev older than the inventory; spec `trace` differs from the milestones refs |
| 4 | spec → plan | Plan `spec_rev` ≠ spec `rev`; AC in spec missing from the plan's AC mapping |
| 5 | plan → tasks | Tasks `plan_rev` ≠ plan `rev`; AC without implementation or test tasks |
| 6 | tasks → code | Checked tasks without an evidence line |
| 7 | spec → verify | Verify `spec_rev` ≠ spec `rev`; AC not present in verify; story `done` while verify is not approved |
| 8 | process | CRs in `draft`/`approved` that are not yet applied; artifacts with `status: stale`; `gate_override`; open blocking discrepancies |

To check #1, run `shasum -a 256 <file> | cut -c1-12` for each input file.

Output (in the constitution's artifact language):

1. Trace matrix per story, one row each:

| Story | Inventory refs | Spec | Plan | Tasks | Verify | Health |
|-------|----------------|------|------|-------|--------|--------|

   Cells look like `r2 ✅`, `r1 ⚠️ stale (need r2)` or `—`. Health is ✅ in sync, ⚠️ drift, or ⛔ broken.
2. Gap list grouped by link #1–#8, each with a location and the exact command that fixes it (for example, "input đổi → `/sdlc-change orders`").
3. One-line verdict: in sync, or N gaps (critical: X).
