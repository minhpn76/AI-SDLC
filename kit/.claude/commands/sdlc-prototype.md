---
description: Track B → A bridge — generate low-fi HTML wireframes from a clarified brief so it can be ingested like a real design
argument-hint: "<module-slug>"
---

Bridge Track B into Track A. Once the PM approves the wireframes they become the design source of truth, and the module follows the Track A flow from there.

Input: $ARGUMENTS (module slug)

Preconditions:
- `docs/sdlc/modules/<module>/brief.md` exists. If its status is not `clarified`, warn the user and ask whether to continue anyway.

Steps:

1. From the brief's capabilities and personas, list the screens needed (pages, modals, drawers). Show the list to the user and confirm before generating.
2. For each screen, write `docs/sdlc/modules/<module>/_inputs/design/<NN>-<slug>.html`:
   - Single self-contained file, plain HTML + minimal inline CSS, grayscale, no external assets.
   - Realistic sample data (generic placeholders, no real PII).
   - Show every state with sections labelled clearly: default, loading, empty, error, no-permission. A `<details>` block per state is fine.
   - Semantic HTML (header/nav/main, label for inputs, buttons vs links) so ingest can parse it reliably.
   - Top comment: `<!-- PROTOTYPE · generated from brief · CAP-xx, CAP-yy -->`.
3. Write `_inputs/design/index.html` linking all screens with a short flow description.
4. Write `_inputs/fsd.md` by converting the clarified brief: capabilities → functional sections, business rules, clarification decisions. Mark it `<!-- generated from brief.md -->`.

Output to user:
- Screen list + path to `index.html` (ask them to open it in a browser to review)
- Next: review and edit the prototypes, then `/sdlc-ingest <module>`

Rules:
- Wireframes are not final visual design. They exist to agree on structure, content, and states.
- If a real designer will deliver designs later, replace files in `_inputs/design/` and re-run `/sdlc-ingest`.
