---
description: Write technical plan + API contracts for an approved spec, per layer (FE/BE/MOBILE)
argument-hint: "<story-id> [technical notes]"
---

Produce the HOW for one story.

Input: $ARGUMENTS (first token = story ID)

Preconditions:
- Read `docs/sdlc/constitution.md` (layers, stack, principles).
- Load `docs/sdlc/modules/*/stories/<id>*/spec.md`.
- Gate G1: the spec must have `status: approved` and no `[NEEDS CLARIFICATION]`. Otherwise stop, unless the input contains `--force`, in which case continue and add `gate_override: G1` to the plan frontmatter.

Steps:

1. Research the existing code in every layer listed in the spec's `layers` (use the paths from the constitution). Find existing patterns, modules, components, API style, auth, error format, test setup. Delegate to an Explore agent per layer when the codebase is large. Reuse what exists. Do not introduce a new library when an equivalent is already used.
2. Write `plan.md` next to the spec from `docs/sdlc/_templates/plan.md`:
   - Constitution check: each principle passes, or the exception is justified.
   - Data model changes and migrations.
   - API contracts summary. Write full contracts into `contracts/` in the format the BE stack already uses (OpenAPI yaml by default). Include error responses and auth.
   - Per-layer design, using only the layers listed in the spec.
   - AC → implementation mapping: every AC must appear here.
   - Test strategy, risks, rollout.
3. If the plan reveals a gap in the spec (an AC that cannot be implemented as written, or a missing rule), do not change the spec silently. Add it to the spec's Open questions and tell the user.
4. Set `spec_rev` to the spec's current `rev`. On a new plan, set `rev: 1`. When revising an existing plan (stale or spec_rev mismatch), update only the parts affected by the AC that changed, bump `rev`, and list the contract changes explicitly. A contract change affects every consumer layer.
5. Set `status: in-review` and update the story status to `plan` in `milestones.md` (unless it is already further along).

Output to user: approach summary (3–5 bullets), contracts created, risks, and next step: Tech Lead reviews it, then `/sdlc-approve <plan path>`.
