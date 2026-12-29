# Architecture — DeskPilot

> **Status:** Mostly **PROPOSED**. Only the initial SwiftUI app entry point (`DeskPilotApp.swift` + placeholder `ContentView.swift`) is currently implemented.

---

## 1. High-Level System Overview

```text
iPhone (DeskPilot iOS App)  <---- Local Network (TLS / WebSockets / HTTP) ---->  Windows 11 PC (Native Monitoring Agent)
```

---

## 2. iOS Application (Proposed Modular MVVM)

- **Currently implemented:**
  - `Sources/DeskPilot/DeskPilotApp.swift` — `@main` SwiftUI app entry point.
  - `Sources/DeskPilot/ContentView.swift` — minimal placeholder view.
- **Planned layers:**
  - **Views (SwiftUI):** Dashboard, metric cards, charts (Swift Charts), process list, remote touchpad/keyboard, media/power controls, pairing/settings.
  - **ViewModels (`@Observable` / `ObservableObject`):** UI state, command dispatch, metric stream binding.
  - **Services / Networking:** `URLSession` REST client, WebSocket streaming client, `Network` framework local discovery (e.g., Bonjour/mDNS), reconnection/backoff logic.
  - **Models:** Strictly typed `Codable` structs for metrics, processes, host info, commands, and errors.
  - **Security:** Keychain wrapper for pairing tokens, session credentials, and pinned host identity.

---

## 3. Windows Monitoring Agent (Proposed — Native Windows)

- **Critical constraint:** The monitoring agent **must run natively on Windows 11**, **never inside WSL2**, so it has direct access to Windows hardware sensors, GPU telemetry, process control, media keys, and power controls.
- **Candidate future stack:**
  - Python + FastAPI
  - WebSockets for real-time metric streaming and low-latency remote input
  - `psutil` for CPU, RAM, disk, network, and process metrics
  - GPU-specific integrations (AMD Radeon / Windows performance counters / LibreHardwareMonitor as appropriate)
  - Optional SQLite for local historical persistence

---

## 4. Communication & Security Design (Planned)

- **Local network discovery:** Bonjour/mDNS or explicit host IP/QR code pairing.
- **Pairing & authentication:** One-time pairing flow issuing a revocable token stored in iOS Keychain.
- **Transport security:** TLS (`wss://` / `https://`) with certificate pinning or trusted local CA.
- **Resilience:** Heartbeats, automatic reconnection with exponential backoff, graceful offline/stale-data UI states, and explicit network error handling.
