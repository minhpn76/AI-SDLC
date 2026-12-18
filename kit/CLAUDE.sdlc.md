<!-- AI-SDLC:BEGIN -->
## AI-SDLC workflow

This repo uses the AI-SDLC kit. All product artifacts live in `docs/sdlc/`. Read `docs/sdlc/constitution.md` before any SDLC work.

Hierarchy: Module → Epic → Milestone → User Story → spec → plan (+contracts) → tasks → verify

Source of truth:
- UI/UX: design HTML in `docs/sdlc/modules/<m>/_inputs/design/`
- Business rules: FSD (`_inputs/fsd.md`) or the clarified `brief.md`
- Conflicts go to `discrepancies.md`. Never resolve them silently.

Gates (human approval via `/sdlc-approve`): G0 milestones → G1 spec → G2 plan → G3 verify. Don't move past a gate that hasn't been approved unless the user passes `--force`.

Change management:
- Once `inventory.md` exists, new or changed design/FSD files go through `/sdlc-change`. Never re-ingest and never edit inventory by hand.
- Items and artifacts carry a `rev`. Downstream artifacts record the upstream rev they were built from (`trace`, `spec_rev`, `plan_rev`). A mismatch means stale.
- Editing an approved artifact bumps its `rev` and resets it to `in-review`.
- `done` stories are never reopened. Changes to them become delta stories.
- Use `/sdlc-trace` to list gaps across inputs ↔ inventory ↔ stories ↔ spec ↔ plan ↔ tasks ↔ verify.

Rules for every agent:
- Only implement what the approved spec says. Put extra ideas under Follow-ups.
- A change to a spec or contract during implementation means: stop, record the change, and ask.
- Mark tasks done only with evidence (commands run and their results).
- Use the build/test/lint commands from the constitution, not guessed ones.
<!-- AI-SDLC:END -->
