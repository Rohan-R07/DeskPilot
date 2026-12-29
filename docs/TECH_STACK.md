# Tech Stack — DeskPilot

| Layer | Technology | Status | Notes |
| --- | --- | --- | --- |
| iOS Language | Swift | Verified manifest (`swift-tools-version: 6.0`) / Previously reported Swift 6.4.4 | Verify `swift --version` in interactive WSL shell |
| iOS UI | SwiftUI | Implemented (minimal scaffold) | Targets iOS 17+ / macOS 14+ in `Package.swift` |
| iOS Build/Deploy | SwiftPM + `xtool` | Binary verified (`/usr/local/bin/xtool`) | Darwin SDK previously reported from Xcode 27.3 |
| iOS Charts | Swift Charts | Planned | Phase 4 |
| iOS Networking | `URLSession`, WebSockets, `Network` framework | Planned | Phase 2+ |
| iOS Concurrency | Swift Concurrency (`async`/`await`) | Planned / Standard | Prefer over completion handlers |
| iOS Secrets | Keychain | Planned | Never hardcode tokens/credentials |
| Device Tooling | `libimobiledevice` (`idevice_id`, `idevicepair`, `ideviceinfo`), `usbmuxd` | Verified present on Ubuntu | `/usr/bin/*`, `/usr/sbin/usbmuxd` |
| Windows Agent | Python, FastAPI, WebSockets, `psutil` | Planned (native Windows only) | Must NOT run inside WSL2 |
| Local Persistence | SQLite (optional on Windows agent) | Planned | For historical telemetry if needed |
| Dev Host | Windows 11 + WSL2 Ubuntu 24.04.5 LTS | Ubuntu verified; Windows host previously reported | AMD Ryzen AI 7 350, 24 GB RAM, 1 TB SSD, Radeon iGPU |
| Test Device | iPhone 12 mini (`iPhone13,1`, arm64e) | Previously reported iOS 27.3.1 | Re-verify after OS updates |
