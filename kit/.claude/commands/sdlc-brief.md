---
description: Track B — turn a short request into a structured brief with capabilities, rules and clarification markers
argument-hint: "<module-slug> <raw request text>"
---

Track B: there is no FSD or design yet, only a request. Produce a brief focused on WHAT and WHY, never HOW.

Input: $ARGUMENTS  (first token = module slug, rest = raw request)

Preconditions:
- Read `docs/sdlc/constitution.md`. If missing, stop and tell the user to run `/sdlc-init`.
- If `docs/sdlc/modules/<module>/brief.md` exists, update it instead of overwriting, and keep the clarifications log.

Steps:

1. Create `docs/sdlc/modules/<module>/brief.md` from `docs/sdlc/_templates/brief.md`. Propose a 3-letter module code.
2. Paste the raw request verbatim in §1.
3. Fill problem, personas, goals, scope, capabilities, business rules. Use industry-standard defaults for routine details (pagination, sorting, timestamps, basic validation) and record them as assumptions in §8.
4. Mark only decisions that change scope, data, permissions, or UX flow with `[NEEDS CLARIFICATION: <specific question>]`. Max 10 markers. Prioritize: scope > security/permissions > data > UX > everything else.
5. Also create an empty `discrepancies.md` from template (used later).

Output to user:
- Short summary of the capabilities
- The list of `[NEEDS CLARIFICATION]` items
- Next: `/sdlc-clarify <module>`

Rules:
- No tech stack, framework, API or DB details in the brief.
- Write content in the constitution's artifact language.
