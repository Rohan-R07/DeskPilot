# AGENTS.md — DeskPilot Engineering Instructions

This is the central instruction file for all AI coding agents working on **DeskPilot**.
Read this file at the start of every session before making changes.

---

## 1. Project Identity

- **Name:** DeskPilot
- **Vision:** A native iOS application that transforms an iPhone into a personal PC monitoring and remote-control interface — a personal alternative to a Steam Deck-style companion for a Windows PC.
- **Scope (long-term planned capabilities):**
  - Real-time CPU, RAM/memory, GPU, disk, and network throughput monitoring.
  - CPU and GPU temperatures where hardware permits.
  - Running process monitoring.
  - Remote touchpad, keyboard, media controls, and PC power controls.
  - Secure PC connection and authentication.
  - Live performance dashboards and charts.
- **Current Stage:** Phase 0 (environment/deployment verification) & Phase 1 foundation (initial minimal SwiftUI app). Do not build all planned features at once; develop incrementally.

---

## 2. Developer Environment

### Verified in this repository / local OS check
- **Linux environment:** Ubuntu 24.04.5 LTS (Noble Numbat) inside WSL2.
- **Project directory:** `/home/rohan_r/Projects/ios/DeskPilot`
- **Build & deployment tool binary:** `/usr/local/bin/xtool` (AppImage; requires FUSE in standard shell).
- **Device utilities present:** `idevice_id`, `idevicepair`, `ideviceinfo`, `usbmuxd`.
- **Swift Package Manager:** `Package.swift` declares `swift-tools-version: 6.0`, platforms `.iOS(.v17)` and `.macOS(.v14)`.
- **xtool config:** `xtool.yml` (`version: 1`, `bundleID: com.example.DeskPilot` — placeholder).
- **Source Control:** Not yet initialized as a Git repository (as of documentation setup).

### Previously reported (verify before relying on)
- **Host OS:** Windows 11 on AMD Ryzen AI 7 350, 24 GB RAM, 1 TB SSD, integrated AMD Radeon graphics.
- **WSL2 networking:** NAT mode. Previously observed gateway `172.23.176.1`, Windows service `127.0.0.1:27015` forwarded to `172.23.176.1:27015`. Always rediscover dynamically.
- **iOS toolchain:** Swift 6.4.4, Darwin SDK generated from Xcode 27.3. (`swift` was not on the non-login sandbox PATH during doc setup — verify in an interactive shell.)
- **Test device:** iPhone 12 mini (`iPhone13,1`), arm64e, previously reported iOS 27.3.1.

---

## 3. Architecture Principles

- Use a **modular architecture** with **MVVM** where appropriate for SwiftUI views.
- Keep UI, business logic, networking, and data models clearly separated.
- The **Windows monitoring agent** (future phase) must run natively on Windows — **never inside WSL**.
- Preferred iOS technologies:
  - Swift & SwiftUI
  - Swift Charts
  - URLSession & WebSockets
  - Swift Concurrency (`async`/`await`, actors where needed)
  - Keychain (for credentials/tokens)
  - Network framework (local discovery/connectivity)

---

## 4. Coding Standards

- Write clean, maintainable, idiomatic native Swift.
- Use descriptive, consistent naming.
- Avoid unnecessary third-party dependencies.
- Prefer `async`/`await` over completion handlers.
- Handle errors explicitly; never silently swallow errors.
- Avoid force unwraps (`!`) unless strictly justified and documented.
- Never hardcode secrets, tokens, passwords, or personal device UDIDs.
- Avoid premature abstraction; keep solutions simple and focused.
- Preserve existing working functionality.

Detailed rules live in `.agents/rules/`:
- [engineering-standards.md](.agents/rules/engineering-standards.md)
- [documentation-policy.md](.agents/rules/documentation-policy.md)
- [security-policy.md](.agents/rules/security-policy.md)

---

## 5. Agent Behaviour

Every agent MUST:
1. **Inspect before modifying** — read relevant files and project state first.
2. **Understand existing implementation** before replacing or refactoring it.
3. **Explain significant changes** clearly and concisely.
4. **Avoid assumptions** — distinguish verified facts from historical or unverified notes.
5. **Verify changes** with actual commands, builds, or tests when available.
6. **Never claim unverified functionality works** (e.g., never mark app launch complete without evidence).
7. **Never invent progress**, timestamps, logs, or test results.
8. **Record technical decisions** in `docs/ENGINEERING_DECISIONS.md`.

---

## 6. Development Workflow

1. **Understand** the task, constraints, and acceptance criteria.
2. **Inspect** relevant code, config, and docs.
3. **Plan** the smallest safe, modular change.
4. **Implement** following the coding and security standards.
5. **Test / Verify** using the appropriate build/deployment/check commands.
6. **Document** decisions, troubleshooting findings, and log entries.
7. **Update status** in `docs/PROJECT_STATUS.md` and `docs/SESSION_HANDOVER.md`.

---

## 7. Session Management & Memory Lifecycle

### At the start of EVERY session
Read:
1. `AGENTS.md` (this file)
2. `docs/PROJECT_STATUS.md`
3. `docs/SESSION_HANDOVER.md`
4. Relevant recent entries in `docs/DEVELOPMENT_LOG.md`
5. Relevant sections of `docs/TROUBLESHOOTING.md` and `docs/DEVICE_SETUP.md` (if working on device/build/deploy)

### During a session
- Record significant architectural decisions in `docs/ENGINEERING_DECISIONS.md`.
- Record both successful and unsuccessful troubleshooting steps in `docs/TROUBLESHOOTING.md`.
- Update documentation immediately when verified facts change.

### At the end of EVERY meaningful session
- Update `docs/PROJECT_STATUS.md`
- Append a factual entry to `docs/DEVELOPMENT_LOG.md`
- Update `docs/SESSION_HANDOVER.md`
- Update `docs/TROUBLESHOOTING.md` / `docs/ARCHITECTURE.md` if applicable
- Flag any unknown, conflicting, or unverified details explicitly.

Do not rewrite history to make progress look better than it is.

---

## 8. Reusable Skills

Follow the project skills in `.agents/skills/` when relevant:
- [`ios-development`](.agents/skills/ios-development/SKILL.md)
- [`ios-deployment`](.agents/skills/ios-deployment/SKILL.md)
- [`device-troubleshooting`](.agents/skills/device-troubleshooting/SKILL.md)
- [`project-handover`](.agents/skills/project-handover/SKILL.md)
- [`architecture-review`](.agents/skills/architecture-review/SKILL.md)
