---
description: Independently verify a story against AC, design HTML, UI states and constitution; write verify.md
argument-hint: "<story-id>"
---

Input: $ARGUMENTS (story ID)

Preconditions: tasks.md for the story has every task checked. If not, list the unchecked ones and ask whether to verify partially.

Steps:

1. Delegate to the `sdlc-verifier` agent (independent of the implementer). Brief it with:
   - Paths to spec.md, plan.md, contracts/, tasks.md, and the HTML design refs
   - Build/test/lint/run commands per layer from the constitution
   - The branch name and the list of changed files (`git diff --name-only <base>...HEAD` in each repo)
2. The verifier writes `verify.md` from `docs/sdlc/_templates/verify.md`, with `spec_rev` set to the spec's current rev. Every PASS needs evidence. If spec, plan or tasks are stale, stop before delegating and report it.
3. Review the verifier's result. If any AC FAILs or there are High design deviations:
   - Add fix tasks to tasks.md under a new phase "Phase 7 — Fixes" (T9xx), each linked to a defect ID.
   - Set the story status back to `in-progress`.
   - Next step: `/sdlc-implement <id> phase 7`
4. If everything passes: set `status: pass` in verify.md.

Output to user:
- AC pass/fail table (short)
- Items that need manual PM/QA check (things like visual polish, copy, real-device testing)
- Next: `/sdlc-approve <verify path>` to close the story (G3)
