# DeskPilot

**DeskPilot** is a native iOS application designed to turn an iPhone into a personal PC monitoring and remote-control companion — a lightweight, personal alternative to a Steam Deck-style interface for a Windows PC.

> **Status:** Early development (Phase 0 / Phase 1). **Not production-ready.** The repository currently contains the initial SwiftUI app scaffold and the project engineering memory/documentation system.

---

## Vision & Planned Features

All features below are **planned** unless explicitly marked otherwise in [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md):

- **System Monitoring (planned):** Real-time CPU, RAM/memory, GPU utilization, temperatures (where hardware permits), disk usage, and network throughput.
- **Process Monitoring (planned):** Live view of running processes on the Windows host.
- **Remote Controls (planned):** Remote touchpad, remote keyboard, media controls, and PC power controls.
- **Live Dashboards (planned):** Interactive performance charts built with Swift Charts.
- **Secure Connection (planned):** Authenticated local-network communication (WebSockets + TLS + Keychain-backed credentials) between the iPhone app and a native Windows monitoring agent.

---

## Technology Stack

- **iOS App (current):** Swift (`swift-tools-version: 6.0` in `Package.swift`), SwiftUI, Swift Package Manager, `xtool`
- **iOS App (planned):** Swift Charts, URLSession, WebSockets, Swift Concurrency, Keychain, Network framework
- **Windows Agent (planned, separate native Windows component):** Python, FastAPI, WebSockets, psutil, optional SQLite
- **Dev Environment:** Windows 11 host + WSL2 (Ubuntu 24.04.5 LTS), `xtool`, `libimobiledevice`

See [docs/TECH_STACK.md](docs/TECH_STACK.md) for verified vs. historical versions.

---

## Repository Structure

```text
DeskPilot/
├── AGENTS.md                       # Central instructions for AI coding agents
├── README.md                       # This file
├── Package.swift                   # Swift Package Manager manifest
├── xtool.yml                       # xtool project configuration
├── .bsp/xtool.json                 # Build Server Protocol config
├── Sources/
│   └── DeskPilot/
│       ├── DeskPilotApp.swift      # SwiftUI @main entry point
│       └── ContentView.swift       # Initial placeholder SwiftUI view
├── docs/
│   ├── PROJECT_STATUS.md           # Verified milestone tracking
│   ├── DEVELOPMENT_LOG.md          # Chronological session & event log
│   ├── DEVICE_SETUP.md             # Windows, WSL2, and iPhone setup guide
│   ├── TROUBLESHOOTING.md          # Historical issues & recovery steps
│   ├── ARCHITECTURE.md             # Proposed system architecture
│   ├── ROADMAP.md                  # Phased development plan
│   ├── TECH_STACK.md               # Toolchain & planned technologies
│   ├── ENGINEERING_DECISIONS.md    # ADR-style decision log
│   └── SESSION_HANDOVER.md         # Current context for the next session
└── .agents/
    ├── rules/                      # Permanent engineering, doc, & security rules
    └── skills/                     # Reusable task workflows for AI agents
```

---

## Quick Start (Build & Deployment)

Detailed Windows PowerShell, WSL2 NAT, and Ubuntu steps are in [docs/DEVICE_SETUP.md](docs/DEVICE_SETUP.md).

From the Ubuntu WSL2 shell inside `/home/rohan_r/Projects/ios/DeskPilot`:

```bash
# 1. Detect connected iPhone
xtool devices

# 2. Build the app
xtool dev build

# 3. Build, sign, install, and run via USB
xtool dev run --usb
```

> Note: Physical deployment requires the iPhone to be paired, Developer Mode enabled, and the developer certificate trusted on iOS. See [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) for known issues.

---

## Documentation Index

| Document | Purpose |
| --- | --- |
| [AGENTS.md](AGENTS.md) | Permanent rules & workflow for AI coding agents |
| [docs/PROJECT_STATUS.md](docs/PROJECT_STATUS.md) | Current verified vs. pending progress |
| [docs/SESSION_HANDOVER.md](docs/SESSION_HANDOVER.md) | Exact starting point for the next session |
| [docs/DEVELOPMENT_LOG.md](docs/DEVELOPMENT_LOG.md) | Chronological log of work and events |
| [docs/DEVICE_SETUP.md](docs/DEVICE_SETUP.md) | Host, WSL2, networking, and iPhone setup |
| [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) | Documented errors, checks, and recovery |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Proposed iOS ↔ Windows agent architecture |
| [docs/ROADMAP.md](docs/ROADMAP.md) | Phased development roadmap |
| [docs/TECH_STACK.md](docs/TECH_STACK.md) | Current and planned stack |
| [docs/ENGINEERING_DECISIONS.md](docs/ENGINEERING_DECISIONS.md) | Architectural and technical decisions |
