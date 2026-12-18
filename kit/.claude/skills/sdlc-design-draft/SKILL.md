---
name: sdlc-design-draft
description: Use when starting a new feature UI, writing a design brief, assigning Screen IDs, checking Design Ready gate, or freezing a design version.
---

# Design Draft (Phase 1)

Transform PRD / user story into a frozen design, each screen with a Screen ID.

## 1. Write Brief

Brief must include: objectives, user flow, screen list, required design system
(tokens + component library), web breakpoints and mobile dimensions.

## 2. Screen ID Convention

Format: `<FEATURE>-<number>`, e.g., `TRF-01 Transfer form`, `TRF-02 Confirm`,
`TRF-03 Result`. Every screen must have an ID, no "temporary" screens.

## 3. Complete States for Each Screen

Default, loading, empty, error, disabled, success, validation errors,
long text / long translations. If any state is missing, ask again—don't let devs guess.

For fintech specifically: transaction confirmation screen, OTP / authentication,
fee display, currency formatting, pending / failed status are mandatory.

## 4. New Components

If not in the library, mark as `NEW` immediately so Tech Lead can estimate early.

## 5. Freeze

Assign version (`v1.0`), share link. All subsequent changes follow change request:
record reason → update design, bump version → update spec via PR → create new task.
Do not modify directly in an in-progress PR.

## Gate: Design Ready

- [ ] Every screen has Screen ID and name
- [ ] Complete states: loading / empty / error / success / disabled
- [ ] Main flow and error branches all have corresponding screens
- [ ] Only use tokens + components from design system, new components marked `NEW`
- [ ] Both web and mobile (if feature runs on both)
- [ ] PO approves business requirements, Tech Lead approves feasibility
- [ ] Frozen with specific version
