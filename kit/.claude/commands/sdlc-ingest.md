---
description: Track A — read FSD + design HTML, build screen inventory, rules catalog, traceability and discrepancy log
argument-hint: "<module-slug> [MODULE_CODE]"
---

Track A ingest. Design HTML is source of truth for UI/UX, FSD is source of truth for business rules (see constitution §3).

Input: $ARGUMENTS  (first token = module slug, optional second = 3-letter module code)

Preconditions:
- Read `docs/sdlc/constitution.md`. If missing, stop and tell the user to run `/sdlc-init`.
- Module dir: `docs/sdlc/modules/<module>/`. Inputs expected in `_inputs/` (FSD as .md/.pdf/.docx-exported text, design as `_inputs/design/*.html` plus assets). If `_inputs/` is empty, stop and tell the user what to put there.
- If module code not given, propose one and ask the user to confirm before writing.
- If `inventory.md` already exists, stop. Re-ingesting would erase traceability. Tell the user to run `/sdlc-change <module>` instead.

Steps:

1. Read every file in `_inputs/`. For large HTML, read structure first (headings, landmarks, forms, tables, buttons, links), skip inline CSS/SVG noise. Use the `sdlc-design-reader` agent when there are more than 5 HTML files, one batch per agent run, and merge results.
2. Build `inventory.md` from `docs/sdlc/_templates/inventory.md` with `rev: 1`, and set every item to `Rev 1`, `Status active`:
   - Source manifest: one row per input file, hashed with `shasum -a 256 <file> | cut -c1-12`. Ask the user for a version label (e.g. "Design v1, 2025-11-03") or default to today's date.
   - One SCR row per page / modal / drawer, with the exact HTML file path.
   - State coverage: mark ✅ only if the state is visibly designed; otherwise ❌.
   - Interactions: every button / link / form submit / filter / sort with expected outcome.
   - Business rules: extract from FSD, one rule per row, keep original meaning, cite section.
   - Data entities: union of fields shown in design and fields named in FSD.
   - Traceability: Screen ↔ Interactions ↔ Rules. Leave Story column empty.
3. Build `discrepancies.md` from template. Log every:
   - `design-only`: UI element/behavior not described by FSD
   - `fsd-only`: rule with no UI representation
   - `conflict`: design and FSD disagree (e.g. field names, options, flow)
   - `missing-state`: each ❌ in state coverage
   - `ambiguity`: anything you would otherwise have to guess
   Give a concrete recommendation per item and mark `blocking: yes` if it changes scope, data, or permissions.
4. Do not create stories yet.

Output to user:
- Counts: screens, interactions, rules, discrepancies (blocking / non-blocking)
- Top blocking discrepancies needing a PM decision
- Next: resolve blocking items in `discrepancies.md`, then `/sdlc-milestones <module>`

Rules:
- Never silently resolve a conflict. Never invent rules not in FSD; put them in discrepancies as `ambiguity`.
- Write content in the constitution's artifact language.
