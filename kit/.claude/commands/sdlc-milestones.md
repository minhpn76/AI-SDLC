---
description: Break a module into epics, vertical-slice user stories and milestones; fill traceability
argument-hint: "<module-slug>"
---

Turn the inventory into a story map and milestones. Gate G0 approves this output.

Input: $ARGUMENTS (module slug)

Preconditions:
- Read `docs/sdlc/constitution.md`.
- `docs/sdlc/modules/<module>/inventory.md` must exist. If only `brief.md` exists, tell the user to run `/sdlc-prototype` then `/sdlc-ingest` (recommended). If they explicitly want to skip prototyping, build stories from brief capabilities instead and use CAP refs in place of SCR refs.
- Count open discrepancies with `blocking: yes`. List them as warnings. Stories touching them get status `blocked`.

Steps:

1. Group screens and rules into epics by user goal (e.g. "Xem đơn hàng", "Xử lý đơn hàng").
2. Split epics into user stories. Every story must be:
   - A vertical slice: user-visible value, testable end-to-end across the layers it touches
   - Sized S or M. Split anything bigger, for example by sub-feature (list → filter → pagination), by persona, by happy path vs edge cases, or read before write.
   - Traced to at least one SCR (or CAP) and the rules it implements, written as `ID@rev` using the current inventory rev
3. Order stories by dependency and value, then group them into milestones. M1 is the thinnest slice that can be demoed (for example, order list with real data and no filters).
4. Write `milestones.md` from template with `status: draft`. Fill the coverage check.
5. Fill the Story column of the traceability matrix in `inventory.md`.

Output to user:
- Milestone overview table (milestone → stories → demo goal)
- Uncovered screens/rules, blocked stories
- Next: review, then `/sdlc-approve docs/sdlc/modules/<module>/milestones.md`, then `/sdlc-specify <story-id>`

Rules:
- Do not split by layer (no "FE story" or "BE story"). Layers are tagged inside a story.
- Every screen and every rule ends up in a story, or is listed explicitly under Deferred.
