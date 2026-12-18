---
description: Read-only consistency check across inventory, spec, plan, contracts and tasks before implementing
argument-hint: "<story-id>"
---

Read-only analysis. Do NOT modify any file.

Input: $ARGUMENTS (story ID)

Load: constitution, the module's inventory, discrepancies and milestones, and the story's spec, plan, contracts/ and tasks.

Check:

| Category | What to look for |
|----------|------------------|
| Coverage | AC without task, AC without test task, FR without AC, screen state without AC, endpoint without consumer |
| Traceability | Story SCR/BR refs that do not exist in inventory; rules in inventory mapped to this story but missing from the spec |
| Consistency | Field names/types differing between spec data, contracts, and design; terminology drift |
| Constitution | Violations of principles, e.g. layer-split tasks, missing states, missing server-side authz |
| Scope | Tasks or plan items not backed by spec (scope creep) |
| Ambiguity | Remaining `[NEEDS CLARIFICATION]`, vague adjectives, untestable AC |
| Gates | Gate overrides in frontmatter, `stale` artifacts, plan `spec_rev` ≠ spec `rev`, tasks `plan_rev` ≠ plan `rev`, spec `trace` older than inventory item rev |
| Discrepancies | Open blocking items affecting this story |

Output (in the constitution's artifact language):

1. Findings table: ID, Category, Severity (CRITICAL / HIGH / MEDIUM / LOW), Location (file + section), Finding, Suggested fix.
   - CRITICAL: constitution violation, AC with zero coverage, open blocking discrepancy
2. Coverage summary: % of AC with tasks, % with tests.
3. Verdict: `READY` (no CRITICAL/HIGH) or `NOT READY`.
4. Offer concrete edits for the top issues and ask whether to apply them. Do not apply unless the user says yes.
