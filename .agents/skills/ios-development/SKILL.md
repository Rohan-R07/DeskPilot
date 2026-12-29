---
name: ios-development
description: Build and refactor DeskPilot SwiftUI features using clean modular MVVM and Swift Concurrency.
---

# Skill: iOS Development

## Scope
Use when adding, modifying, or reviewing Swift source files under `Sources/DeskPilot/`.

## Procedure
1. Read `AGENTS.md`, `docs/PROJECT_STATUS.md`, and `docs/ARCHITECTURE.md`.
2. Inspect `Package.swift` and relevant files under `Sources/DeskPilot/`.
3. Plan the smallest modular change separating Views, ViewModels, Services, and Models.
4. Implement using idiomatic Swift, SwiftUI, and `async`/`await` with explicit error handling.
5. Build/verify with `xtool dev build` (when available in the current shell).
6. Update `docs/PROJECT_STATUS.md` and `docs/DEVELOPMENT_LOG.md`.

## Safety Constraints
- Do not modify signing configuration or `xtool.yml` unless explicitly requested.
- Avoid force unwraps (`!`) and unnecessary third-party dependencies.
- Never hardcode secrets, tokens, or device UDIDs.
