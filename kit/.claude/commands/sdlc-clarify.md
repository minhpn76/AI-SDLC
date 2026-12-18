---
description: Ask targeted questions to resolve ambiguity in a brief, spec or discrepancy log, then write answers back
argument-hint: "<module-slug | story-id | path to artifact>"
---

Resolve ambiguity with the PM. Works on `brief.md` (Track B), `discrepancies.md` (Track A) or a `spec.md`.

Input: $ARGUMENTS

Resolve target:
- Story ID (e.g. ORD-US-01): glob `docs/sdlc/modules/*/stories/<id>*/spec.md`
- Module slug: use `brief.md` if it exists, plus open rows in `discrepancies.md`
- Path: use it directly

Steps:

1. Collect open items: `[NEEDS CLARIFICATION]` markers, `open` discrepancies, vague words without a measurable meaning ("fast", "user-friendly", "etc.", "some"), missing edge cases or states, and requirements that are not testable.
2. Rank by impact (scope > security/permissions > data > UX > other) and ask at most 5 questions this round. Use the AskUserQuestion tool. Each question must have 2–4 concrete options, and the recommended option should be listed first, marked "(Recommended)", with a one-line reason.
3. After the answers:
   - Replace markers inline with the decided content.
   - Append each Q/A to the clarifications log (brief) or Decision/By/Status columns (discrepancies). Use today's date.
   - Propagate: if a decision affects other artifacts (inventory, milestones, specs), update them and list what changed.
4. If items remain, tell the user how many and suggest running `/sdlc-clarify` again.
5. When a brief has zero markers, set `status: clarified`.

Next step hint:
- Track B brief clarified → `/sdlc-prototype <module>` (recommended) or `/sdlc-milestones <module>`
- Track A discrepancies resolved → `/sdlc-milestones <module>`
- Spec clarified → `/sdlc-approve <spec path>`
