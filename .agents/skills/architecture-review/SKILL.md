---
name: architecture-review
description: Evaluate DeskPilot architecture, coupling, security, scalability, and dependencies without blindly rewriting code.
---

# Skill: Architecture Review

## Scope
Use when reviewing proposed designs, major features, or the Windows ↔ iOS communication protocol.

## Procedure
1. Read `docs/ARCHITECTURE.md`, `docs/ENGINEERING_DECISIONS.md`, and `.agents/rules/security-policy.md`.
2. Inspect affected files and module boundaries.
3. Evaluate:
   - Coupling and separation of concerns (View / ViewModel / Service / Model).
   - Security (authentication, TLS, Keychain storage, no hardcoded secrets).
   - Windows host constraint (monitoring agent runs natively on Windows, never WSL2).
   - Dependency footprint (avoid unnecessary packages).
   - Resilience (timeouts, reconnects, unavailable sensors).
4. Document concrete findings and trade-offs. Record accepted decisions in `docs/ENGINEERING_DECISIONS.md`.

## Safety Constraints
- Do not rewrite working code without a clear, approved reason.
- Clearly distinguish proposed architecture from implemented code.
