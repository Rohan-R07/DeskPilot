---
name: ios-deployment
description: Build, detect the physical iPhone, sign, install, and verify DeskPilot via xtool.
---

# Skill: iOS Deployment

## Scope
Use when building, deploying, or verifying DeskPilot on the physical iPhone from WSL2.

## Procedure
1. Read `docs/DEVICE_SETUP.md` and `docs/TROUBLESHOOTING.md`.
2. Inspect `xtool.yml` and `Package.swift` (do not modify without approval).
3. Check active transport: verify whether `USBMUXD_SOCKET_ADDRESS` is set (Windows TCP forwarding) or unset (local `usbmuxd` + `usbipd-win`).
4. Detect device: `idevice_id -l` and `xtool devices`.
5. Build: `xtool dev build`.
6. Deploy: `xtool dev run --usb` (handles provisioning, signing, packaging, installation, and launch).
7. Confirm visually/explicitly on the iPhone that the app actually launched (distinguish install from launch).
8. Record results in `docs/PROJECT_STATUS.md` and `docs/DEVELOPMENT_LOG.md`.

## Safety Constraints
- Do not commit device UDIDs or Apple Account credentials.
- Do not assume `usbipd-win` and Windows `portproxy` can be used simultaneously.
- Never mark launch as verified without confirmation.
