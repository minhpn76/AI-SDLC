---
name: sdlc-page-spec
description: Use when drafting a page spec from a frozen design, reviewing a SPEC file, or checking the Spec Approved gate. Produces SPEC-<ScreenID>.md in docs/specs/.
---

# Page Spec (Phase 2)

Each Screen ID has exactly one page spec in the repo. Spec is the source of truth for
behavior, design is the source of truth for visuals.

## Location in Repo

```
docs/specs/
  <FEATURE>/
    _feature.md          # overall flow, shared rules
    <FEATURE>-01-*.md    # one file per screen
```

## Template

```markdown
# SPEC-<ID> — <Screen Name>
Status: Draft | Reviewed | Approved | Shipped
Design: <link> (v1.0) · Screen ID: <ID>
Platforms: Web, Mobile

## 1. Purpose
## 2. Entry & exit (route, where from, where to on success / cancel)
## 3. Layout & components (each section → component in library, mark NEW if not exists)
## 4. Fields & validation (table: field | type | required | rule | error i18n key)
## 5. States (conditions for each state: loading, empty, error, success, disabled)
## 6. Interactions & navigation
## 7. Data contract (endpoint, request / response, error codes, mock JSON)
## 8. Localization (i18n keys, currency format, date format)
## 9. Analytics & logging (event name, do not log PII)
## 10. Accessibility
## 11. Acceptance criteria (AC-01, AC-02… in Given / When / Then format)
## 12. Out of scope & Open questions
## Changelog
```

## Data Contract Convention

Mock data in plain JSON, use only string literals (no enums, no TypeScript variables)
for immediate copy-paste. Always include `null` cases for optional fields.
Contract must match backend and be frozen together with design freeze.

## Review Process

Open PR with spec file → PO, Designer and a dev review directly on PR →
merge = `Approved`.

## Gate: Spec Approved

- [ ] Every state in design has condition description
- [ ] Every field has validation rule and error key
- [ ] Data contract matches backend, includes mock JSON with edge cases
- [ ] ACs have IDs, are testable (not like "displays nicely")
- [ ] No blocking Open questions remain
- [ ] Spec PR approved by PO, Designer and dev
