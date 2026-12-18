# Changelog

All notable changes to the AI-SDLC Kit are recorded here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [Semantic Versioning](https://semver.org/).

The current version is in [`VERSION`](VERSION).

## How to version a change

| Bump | When | Example |
|------|------|---------|
| **MAJOR** `x.0.0` | Breaking: repos that already use the kit must migrate | Rename/remove a command, skill or agent; change artifact frontmatter, the `rev`/trace chain or the gates |
| **MINOR** `1.x.0` | New, backward-compatible capability | New command, skill, agent, template, optional field or track |
| **PATCH** `1.1.x` | Fix or wording, behavior unchanged | Typo, clarify a prompt, fix `install.sh` |

Release steps:
1. While working, add each change under `## [Unreleased]` (Added / Changed / Fixed / Removed).
2. To release: rename `[Unreleased]` to `[x.y.z] - YYYY-MM-DD`, add a fresh empty `[Unreleased]` above it, write `x.y.z` into `VERSION`, and update the **Version** line at the top of `README.md`.
3. A MAJOR release must include a **Migration** note.

## [Unreleased]

## [1.1.0] - 2026-11-04

### Added
- Skill `sdlc-scoping`: impact analysis, risk and estimate before a feature (gate G-1).
- Skill `sdlc-api-contract`: contract-first API, mock server, types.
- Skill `sdlc-security-review`: security gate with checklist and STRIDE threat model.
- Skill `sdlc-hotfix`: production bug classification and fast-track fix.

### Changed
- SDLC coverage raised from ~68% to ~85% (see `VERIFICATION_REPORT.md`).

## [1.0.0] - 2026-11-04

### Added
- Track C: reverse-engineer an FSD from HTML UI/UX only (`/sdlc-reverse-fsd`, skill `sdlc-reverse-fsd`).
- `USAGE_GUIDE.md` covering Tracks A, B and C.

## [0.9.0] - 2026-11-02

### Added
- First release: commands, agents and templates for Track A (FSD + design) and Track B (brief → prototype).
- Initial 7 skills for Track A/B.
- Gates G0–G3, `install.sh`.
