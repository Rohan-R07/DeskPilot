# Roadmap — DeskPilot

> Development is incremental. Future phases are **not started** unless marked otherwise in [PROJECT_STATUS.md](PROJECT_STATUS.md).

---

### Phase 0 — Development Environment & Deployment *(In Progress)*
- **Objective:** Reliably build, sign, install, and launch DeskPilot on the physical iPhone 12 mini from Ubuntu WSL2.
- **Deliverables:** Working `xtool` + Darwin SDK toolchain, verified USB/USBMUX transport, Developer Mode enabled, certificate trusted, first verified app launch.
- **Technical considerations:** WSL2 NAT networking, `usbipd` vs. `portproxy`, `xtool opTimeout` diagnosis.
- **Acceptance criteria:** `xtool dev run --usb` builds, installs, and launches DeskPilot on the iPhone without manual errors.
- **Dependencies:** Physical iPhone, Apple Account auth in `xtool`.

### Phase 1 — Basic SwiftUI App & Project Foundation *(Partially Started)*
- **Objective:** Establish a clean, modular SwiftUI shell, navigation structure, and Git baseline.
- **Deliverables:** Git repo initialized, proper `bundleID` (when ready), app navigation tabs/shell, placeholder dashboard states, initial unit test target.
- **Technical considerations:** Swift 6 concurrency compliance, clean MVVM separation, iOS 17+ compatibility.
- **Acceptance criteria:** App launches cleanly with structured navigation and passing build/tests.
- **Dependencies:** Phase 0.

### Phase 2 — PC Connection & Secure Pairing *(Not Started)*
- **Objective:** Build the native Windows monitoring agent skeleton and secure iPhone ↔ PC pairing.
- **Deliverables:** Native Windows FastAPI/WebSocket server, local discovery/manual connect, pairing token flow, iOS Keychain storage, connection status UI.
- **Technical considerations:** Must run natively on Windows (not WSL2); TLS, authentication, timeout/reconnect handling.
- **Acceptance criteria:** iPhone pairs once, reconnects automatically, and rejects unauthenticated requests.
- **Dependencies:** Phase 1.

### Phase 3 — Live Performance Monitoring *(Not Started)*
- **Objective:** Stream and display real-time PC telemetry.
- **Deliverables:** CPU, RAM, GPU utilization, temperatures (where hardware permits), disk utilization/storage, and network throughput.
- **Technical considerations:** Sampling interval tuning, graceful handling of unavailable sensors, low battery/CPU overhead.
- **Acceptance criteria:** Live metrics update reliably on iPhone with accurate units and stale/offline indicators.
- **Dependencies:** Phase 2.

### Phase 4 — Interactive Dashboard & Charts *(Not Started)*
- **Objective:** Visualize live and recent historical performance using Swift Charts.
- **Deliverables:** Customizable metric cards, rolling time-series charts, compact/detail views.
- **Technical considerations:** Bounded in-memory ring buffers, smooth 60fps SwiftUI rendering.
- **Acceptance criteria:** Charts update smoothly without memory leaks or UI jank.
- **Dependencies:** Phase 3.

### Phase 5 — Remote Touchpad & Keyboard *(Not Started)*
- **Objective:** Low-latency pointer and text input from iPhone to Windows PC.
- **Deliverables:** Touchpad gestures (move, click, scroll), on-screen keyboard forwarding, special keys.
- **Technical considerations:** WebSocket latency, input throttling, explicit safety/lock state.
- **Acceptance criteria:** Responsive cursor movement and accurate text entry on the Windows host.
- **Dependencies:** Phase 2.

### Phase 6 — Media Controls *(Not Started)*
- **Objective:** Control Windows media playback and volume from iPhone.
- **Deliverables:** Play/pause, next/previous, volume slider, mute toggle.
- **Technical considerations:** Windows media key APIs, state sync back to iOS.
- **Acceptance criteria:** Commands take effect immediately and UI reflects current state.
- **Dependencies:** Phase 2.

### Phase 7 — Process Management & Power Controls *(Not Started)*
- **Objective:** View running processes and safely execute power actions.
- **Deliverables:** Process list (search/sort by CPU/RAM), optional terminate confirmation, sleep/restart/shutdown with confirmation dialogs.
- **Technical considerations:** Explicit user confirmation for destructive actions; privilege boundaries on Windows.
- **Acceptance criteria:** Process list updates cleanly; power actions require explicit confirmation.
- **Dependencies:** Phase 3.

### Phase 8 — Security Hardening & Performance Optimisation *(Not Started)*
- **Objective:** Audit security, reliability, and performance across iOS and Windows.
- **Deliverables:** Security review, TLS verification, token rotation/revocation, profiling, documentation polish.
- **Technical considerations:** Zero hardcoded secrets, minimal network exposure, reconnect stress tests.
- **Acceptance criteria:** Documented security checklist passed and stable long-running sessions verified.
- **Dependencies:** Phases 2–7.
