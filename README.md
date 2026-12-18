# AI-SDLC Kit

**Version 1.1.0** · see [CHANGELOG.md](CHANGELOG.md) for history and how to bump the version.

Complete spec-driven product development workflow for Claude Code. The kit covers all phases from planning to maintenance with 11 skills across 3 workflow tracks.

**v1.1 New Features:**
- ✅ Feature scoping with impact analysis (`sdlc-scoping`)
- ✅ API contract-first development (`sdlc-api-contract`)
- ✅ Security review gate with threat modeling (`sdlc-security-review`)
- ✅ Production hotfix fast-track workflow (`sdlc-hotfix`)

The kit extends GitHub Spec Kit (constitution, specify, clarify, plan, tasks, analyze, implement) and adds:

- Track A, when FSD and design HTML exist: ingest design to create screen inventory and discrepancy log
- Track B, bridge from requirements: generate HTML prototype from brief for PM approval
- Track C, reverse engineer FSD from HTML UI/UX only
- 4 gates requiring approval (G-1 to G3), plus independent verify from implement
- Stack-agnostic: FE/BE/Mobile declared in constitution, supports both monorepo and polyrepo

## Installation

```bash
./kit/install.sh /path/to/your-repo
```

The script copies `.claude/commands/sdlc-*`, `.claude/agents/sdlc-*`, `.claude/skills/sdlc-*`, and `docs/sdlc/_templates/` to the target repo, and adds a section to `CLAUDE.md`. The script does not overwrite existing files unless run with `--force`. However, `constitution.md` and `modules/` are always preserved.

For polyrepo (FE, BE, Mobile in separate repos): create a `product-specs` repo as spec hub, install kit there, then open Claude Code with:

```bash
claude --add-dir ../web-app --add-dir ../api --add-dir ../mobile-app
```

## Workflow

```
                 Track A (has FSD + design)           Track B (only requirements)
                 ─────────────────────────           ───────────────────────────
                          │                          /sdlc-scoping (impact analysis)
                          │                          /sdlc-brief
                          │                          /sdlc-clarify  (iterate until clear)
                          │                          /sdlc-prototype  ──► _inputs/design/*.html
                          │                                   │
                 drop files into _inputs/              ┌─────┘
                          │                           │
                          ▼                           ▼
                 /sdlc-ingest  ◄────────────────────────────┐
                 /sdlc-clarify (handle discrepancies)       │
                          │                                  │
                 /sdlc-api-contract (freeze contract)       │  Track C
                 /sdlc-milestones ──► [G0] approve          │  (only HTML)
                          │                                  │  /sdlc-reverse-fsd
   per story:    /sdlc-specify  ──► /sdlc-clarify ──► [G1] │  (reverse engineer)
                 /sdlc-plan     ──► [G2] approve            │  └────────────────►
                 /sdlc-tasks    ──► /sdlc-analyze
                 /sdlc-implement
                 /sdlc-verify   ──► /sdlc-security-review ──► [G3] approve
                 /sdlc-ship

   production:   /sdlc-hotfix (bug classification & fast-track)

   any time: /sdlc-status
```

Run `/sdlc-init` once per project to create constitution. The command auto-detects stack, build/test commands, and existing layers in the repo.

## Commands

| Command | Who runs | Result |
|---------|----------|--------|
| `/sdlc-scoping <feature>` | PM + TL | Impact analysis, risk, estimate; gate G-1 |
| `/sdlc-init` | PM + TL | `constitution.md`: stack, layers, principles, gates |
| `/sdlc-ingest <module>` | PM | `inventory.md` + `discrepancies.md` |
| `/sdlc-brief <module> <requirement>` | PM | `brief.md` with `[NEEDS CLARIFICATION]` markers |
| `/sdlc-clarify <target>` | PM | Q&A, results written back to artifact |
| `/sdlc-prototype <module>` | PM | Wireframe HTML + `fsd.md` from brief |
| `/sdlc-reverse-fsd <module>` | PM | Generate FSD from HTML with assumptions |
| `/sdlc-api-contract <endpoint>` | PM/TL | Freeze API contract, mock server, types |
| `/sdlc-milestones <module>` | PM | `milestones.md`: epics, story map, milestones |
| `/sdlc-specify <story>` | PM | `spec.md`: AC, states, edge cases |
| `/sdlc-plan <story>` | TL | `plan.md` + `contracts/` |
| `/sdlc-tasks <story>` | TL | `tasks.md` with layer tags, ACs, parallelization |
| `/sdlc-analyze <story>` | TL | Consistency report (read-only) |
| `/sdlc-implement <story> [range]` | AI | Code per task, with evidence |
| `/sdlc-verify <story>` | AI | `verify.md`, by independent verifier agent |
| `/sdlc-security-review <story>` | TL/Security | Security gate: checklist, threat model |
| `/sdlc-approve <file>` | PM/TL/QA | Check gate conditions then record approval |
| `/sdlc-ship <story>` | TL | Deploy with gradual rollout, monitoring |
| `/sdlc-hotfix classify <bug>` | Dev | Bug classification, fast-track workflow |
| `/sdlc-status [module]` | Everyone | Dashboard and PM's todo list |
| `/sdlc-change <module> [--apply CR]` | PM | When design/FSD changes: diff → impact → CR |
| `/sdlc-trace [module] [story]` | PM/TL | Gap and drift report (read-only) |

Gates block the next step until approved. To bypass, add `--force`; the artifact gets `gate_override` marked and `/sdlc-status` will warn.

## Directory Structure

```
docs/sdlc/
  constitution.md
  _templates/
  modules/orders/
    _inputs/
      fsd.md
      design/*.html
    brief.md                 # only in Track B
    inventory.md
    discrepancies.md
    milestones.md
    stories/ORD-US-01-order-listing/
      spec.md  plan.md  contracts/  tasks.md  verify.md
```

## Example: Orders Module (Track A)

```
/sdlc-init  "Sales management system with web admin, API, and mobile app"
# drop fsd.md and design/*.html into docs/sdlc/modules/orders/_inputs/
/sdlc-ingest orders ORD
/sdlc-clarify orders               # PM resolves blocking discrepancies
/sdlc-milestones orders            # M1 Listing: ORD-US-01 list, ORD-US-02 filter, ORD-US-03 pagination
/sdlc-approve docs/sdlc/modules/orders/milestones.md
/sdlc-specify ORD-US-01
/sdlc-approve docs/sdlc/modules/orders/stories/ORD-US-01-order-listing/spec.md
/sdlc-plan ORD-US-01
...
```

## When Design or FSD Changes

After the first ingest, do not ingest again. Replace HTML or FSD in `_inputs/` then run:

```
/sdlc-change orders "Design v2 after client review"
# → changes/CR-001-*.md: which files changed, which SCR/BR changed (cosmetic/behavioral/structural), which stories affected
/sdlc-approve docs/sdlc/modules/orders/changes/CR-001-*.md
/sdlc-change orders --apply CR-001
# → inventory bumps to new rev; affected spec/plan/tasks become stale
/sdlc-trace orders              # see remaining gaps
/sdlc-specify ORD-US-01         # update spec to rev 2, then back through G1 → plan → tasks
```

How tracking works:

```
_inputs/*.html ──hash──► inventory SCR-ORD-01@2 ──► story refs ──► spec.trace ──► plan.spec_rev ──► tasks.plan_rev
                                                                       └─────────────────────► verify.spec_rev
```

Any mismatched rev in the chain makes downstream artifacts stale, and `/sdlc-implement`, `/sdlc-approve` will block. How to handle depends on story status:

| Story status | When behavioral/structural change occurs |
|--------------|------------------------------------------|
| todo | Only update refs |
| spec / plan / tasks | Affected artifacts become stale and go back through gate |
| in-progress | PM chooses: update spec now, or finish per old spec then split change into story delta |
| verify / done | Do not reopen; create story delta `ORD-US-01-CR001` |

Cosmetic changes (color, spacing, copy) do not make spec stale.

## Key Principles

- Design dictates UI/UX, FSD or brief dictates business rules. When they conflict, PM decides via `discrepancies.md`.
- Split stories by vertical slice, not by layer. Layer is a tag within story and task.
- Spec describes WHAT/WHY only. HOW belongs to plan.
- Changing contract or spec during implementation means going back to the corresponding gate.
- Every PASS in verify must have evidence.
