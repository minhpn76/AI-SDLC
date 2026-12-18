---
name: sdlc-verify
description: Use when verifying a PR or staging build, generating test cases from ACs, doing design QA, or routing a bug back to the right phase. Covers the 5 verification layers.
---

# Verify (Phase 5)

5 layers, automated first then manual. Build proceeds to Ship only when all 5 layers pass.

| Layer | What to check | Who / tool | When |
| --- | --- | --- | --- |
| 1. Static & unit | Lint, typecheck, unit tests for validation, currency format, hooks | CI | Every PR |
| 2. Code review | Matches spec, within task scope, code quality | Reviewer + Claude review | Every PR |
| 3. Design QA | Spacing, typography, colors, states vs frozen design | Designer / FE, visual regression (Storybook, Playwright screenshots) | Before merge or on staging |
| 4. Functional QA | Test cases from ACs; e2e main flows | QA, Playwright (web), Maestro or Detox (mobile) | On staging |
| 5. Fintech checks | Checklist below | QA + FE Lead | On staging, before release |

## Fintech Checklist

- [ ] Currency: rounding, decimals, locale separators, correct currency
- [ ] Block double submit when clicking confirm multiple times
- [ ] Timeout, network loss, retry do not create duplicate transactions
- [ ] Session expiry mid-flow handled correctly
- [ ] Sensitive data masked on UI, not in logs / analytics
- [ ] Pending / failed status displays per spec
- [ ] Basic accessibility: input labels, focus order, contrast

## Route Bugs to Source (fix at source before cascading down)

| Bug type | Example | Route to |
| --- | --- | --- |
| Code bug | Code does not implement AC as written | Phase 4, reopen task |
| Missing / wrong spec | Encounter case spec does not describe | Phase 2, update spec, create supplemental task |
| Wrong design | Flow causes confusion, missing screen | Phase 1, change request |

## Gate: Verified

- [ ] CI green and PR merged
- [ ] Design QA passes on staging
- [ ] All test cases for related ACs pass
- [ ] Fintech checklist passes
- [ ] No open Critical / High bugs
