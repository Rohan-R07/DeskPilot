# Project Status — DeskPilot

> Last updated: 2026-12-29 (documentation setup session)
> **Rule:** Never mark a milestone complete without direct evidence. Separate verified facts from previously reported history.

---

## Summary

DeskPilot is at **Phase 0 (Environment & Device Deployment)** / **Phase 1 (Initial SwiftUI App Scaffold)**.
The initial Swift package and placeholder SwiftUI app exist in the repository. Physical device deployment previously progressed through build, provisioning, signing, packaging, and iOS Developer Mode prompts, **but the first successful launch of DeskPilot on the physical iPhone is NOT yet verified.**

---

## Completed and Verified (Repository / Local Machine Check)

- [x] Project directory exists at `/home/rohan_r/Projects/ios/DeskPilot`.
- [x] Ubuntu 24.04.5 LTS (Noble Numbat) verified via `/etc/os-release`.
- [x] `/usr/local/bin/xtool` binary present (AppImage; invoking `--version` inside this sandbox failed due to missing FUSE).
- [x] Device utilities present: `/usr/bin/idevice_id`, `/usr/bin/idevicepair`, `/usr/bin/ideviceinfo`, `/usr/sbin/usbmuxd`.
- [x] Initial Swift package created (`Package.swift`, `swift-tools-version: 6.0`, platforms `.iOS(.v17)` and `.macOS(.v14)`).
- [x] `xtool.yml` created (`version: 1`, placeholder `bundleID: com.example.DeskPilot`).
- [x] `.bsp/xtool.json` configured for `xtool dev build-server`.
- [x] Initial SwiftUI source files exist: `Sources/DeskPilot/DeskPilotApp.swift` and `Sources/DeskPilot/ContentView.swift`.
- [x] `.gitignore` exists and excludes `.build`, `/xtool`, `DerivedData/`, `.netrc`, etc.
- [x] Engineering memory and documentation structure created (`AGENTS.md`, `README.md`, `docs/`, `.agents/`).

## Completed (Previously Reported — Not Re-verified in This Session)

- [x] Swift installed (previously reported: Swift 6.4.4; not on non-login sandbox PATH during doc setup).
- [x] `xtool` installed and Apple Account authentication completed in `xtool`.
- [x] Darwin SDK generated from Xcode 27.3.
- [x] iPhone pairing validated at least once (after `usbmuxd` restart).
- [x] Physical device detected by `xtool`.
- [x] Initial `xtool dev build` succeeded.
- [x] Physical deployment reached provisioning, signing, and packaging.
- [x] iOS displayed an **Untrusted Developer** warning.
- [x] iOS subsequently requested **Developer Mode**.
- [x] Device restart was initiated to enable Developer Mode.

---

## Partially Completed

- **Physical iPhone deployment pipeline:** Reached packaging/connecting/installing and triggered Untrusted Developer + Developer Mode prompts, but end-to-end launch verification is pending.
- **WSL2 ↔ Windows `usbmux` TCP forwarding:** TCP reachability (`nc -vz -w 3 172.23.176.1 27015`) was previously verified, but end-to-end USBMUX protocol reliability over that path is not yet confirmed.

---

## Currently In Progress

- Confirming Developer Mode is enabled and developer certificate is trusted on the iPhone 12 mini.
- Verifying the first successful launch of DeskPilot on the physical iPhone.

---

## Not Started

- Git repository initialization (`git init` and initial commit).
- Replacing placeholder `bundleID` (`com.example.DeskPilot`) in `xtool.yml` if desired.
- Replacing placeholder `ContentView.swift` text with the DeskPilot Phase 1 UI shell.
- Unit tests / test target in `Package.swift`.
- Native Windows monitoring agent (Python / FastAPI / WebSockets / psutil).
- PC connection, pairing, authentication, and TLS.
- Real-time CPU, RAM, GPU, temperature, disk, and network monitoring.
- Process monitoring, remote touchpad, keyboard, media controls, and power controls.

---

## Blocked / Unverified Items

| Item | Status | Notes |
| --- | --- | --- |
| First app launch on physical iPhone | Unverified / Pending | Restart for Developer Mode was initiated; launch not yet confirmed. |
| `xtool opTimeout` root cause | Unresolved / Unknown | Observed after `[Connecting] 100%`; exact root cause not confirmed. |
| End-to-end USBMUX over WSL portproxy | Unverified | Only raw TCP connectivity to port `27015` was verified. |
| `swift` CLI version in current shell | Unverified | Not found on non-login sandbox PATH; check in interactive WSL shell. |
| `xtool --version` | Unverified | AppImage requires FUSE, which is unavailable in the sandbox. |
