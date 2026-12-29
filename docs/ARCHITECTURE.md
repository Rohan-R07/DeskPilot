# Architecture — DeskPilot

> **Status:** Mostly **PROPOSED**. Only the initial SwiftUI app entry point (`DeskPilotApp.swift` + placeholder `ContentView.swift`) is currently implemented.

---

## 1. High-Level System Overview

```text
iPhone (DeskPilot iOS App)  <---- Local Network (TLS / WebSockets / HTTP) ---->  Windows 11 PC (Native Monitoring Agent)
```

---

## 2. iOS Application (Landscape-Only Modular MVVM)

- **Orientation:** **Strict Landscape-Only** (Landscape Left & Landscape Right). Primary viewport: iPhone 12 mini (`812 × 375pt` safe-area-aware). No portrait layouts or portrait bottom-navigation bars.
- **Visual System:** Native **Apple Liquid Glass** (official APIs on iOS 26+; see ADR-006 in `ENGINEERING_DECISIONS.md` for the recommended `.iOS(.v17)` → `.iOS(.v26)` deployment target update).
- **Navigation:** Persistent compact `56pt` leading vertical navigation rail with direct access to all 7 destinations (`Dashboard`, `Workspaces`, `Developer`, `Remote`, `DSA`, `Testing`, `Widgets`), plus `Dashboard (Edit Mode)` toggled in-place.
- **Currently implemented:**
  - `Sources/DeskPilot/DesignSystem/` — `DeskTheme`, `GlassModifiers`
  - `Sources/DeskPilot/Models/` — typed models + clearly labeled `DEMO DATA`
  - `Sources/DeskPilot/ViewModels/DeskPilotStore.swift` — local state
  - `Sources/DeskPilot/Components/` — `StatusHeaderBar`, `LeadingNavRail`, `MetricCard`, `SparklineChart`
  - `Sources/DeskPilot/Views/` — all 8 Stitch screens
- **Planned layers:**
  - **Services / Networking:** `URLSession` REST client, WebSocket streaming client, `Network` framework local discovery (e.g., Bonjour/mDNS), reconnection/backoff logic.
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
