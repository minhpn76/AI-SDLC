---
description: Create or update the project constitution (stack, layers, principles, gates)
argument-hint: "[short description of product and stack, or 'update']"
---

You are setting up the AI-SDLC constitution for this project.

Input: $ARGUMENTS

Steps:

1. If `docs/sdlc/constitution.md` exists, read it. This is an update: keep existing content, apply changes, bump `version` (patch for wording, minor for new principle/layer, major for removed principle) and add a row to the Amendments log.
   Otherwise copy structure from `docs/sdlc/_templates/constitution.md`.
2. Detect the stack instead of guessing. Inspect the repo (and any `--add-dir` directories) for package.json, pom.xml, build.gradle, go.mod, Cargo.toml, pubspec.yaml, Podfile, *.csproj, Makefile, docker-compose, CI configs, and existing CLAUDE.md files. For each detected layer fill Tech stack, Path, Build, Test, Lint, Run local with real commands.
3. Remove layer rows that do not apply. If a layer is mentioned by the user but its repo is not accessible, keep the row and set Path to `<NEEDS CLARIFICATION: path or repo>`.
4. Ask the user (max 5 questions, in one message) only for what cannot be detected: product name, artifact language, repo mode, approvers per gate, any project-specific principles.
5. Write `docs/sdlc/constitution.md` with `status: draft`.
6. Report: detected layers + commands, open questions, and next step:
   - Track A (have FSD + design): put files in `docs/sdlc/modules/<module>/_inputs/` then `/sdlc-ingest <module>`
   - Track B (only a request): `/sdlc-brief <module> <request>`

Rules:
- Never invent build/test commands. If unsure, leave `<NEEDS CLARIFICATION>`.
- Write artifact content in the language the user chooses (default Vietnamese).
