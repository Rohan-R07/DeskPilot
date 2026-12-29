---
name: project-handover
description: Restore full DeskPilot context at session start and update handover docs at session end.
---

# Skill: Project Handover

## Scope
Use at the beginning and end of every meaningful DeskPilot session.

## Procedure (Start)
1. Read `AGENTS.md`, `docs/PROJECT_STATUS.md`, and `docs/SESSION_HANDOVER.md`.
2. Review recent entries in `docs/DEVELOPMENT_LOG.md`.
3. Check `docs/TROUBLESHOOTING.md` if working on device/build/deploy.
4. Confirm unresolved items and current verified state before acting.

## Procedure (End)
1. Update `docs/PROJECT_STATUS.md` with verified progress only.
2. Append a factual entry to `docs/DEVELOPMENT_LOG.md`.
3. Update `docs/SESSION_HANDOVER.md` with the last completed task, unresolved issues, and next recommended step.
4. Flag any unverified or conflicting details explicitly.

## Safety Constraints
- Do not fabricate timestamps, logs, or completion claims.
- Preserve historical log entries verbatim.
