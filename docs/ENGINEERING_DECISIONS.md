# Engineering Decisions — DeskPilot

Short Architecture Decision Records (ADRs) capturing key technical choices.

---

### ADR-001: Native SwiftUI + SwiftPM + `xtool` from WSL2
- **Status:** Accepted (current baseline)
- **Context:** Development takes place on a Windows 11 PC with Ubuntu 24.04.5 LTS in WSL2, targeting a physical iPhone without a local macOS build machine.
- **Decision:** Build DeskPilot as a native SwiftUI app packaged with SwiftPM (`Package.swift`) and built/deployed via `xtool` using a Darwin SDK.
- **Consequences:** Enables native iOS development from Linux/WSL2, but requires maintaining `usbmux`/USB transport (`usbipd-win` or Windows `portproxy`) and careful handling of iOS Developer Mode & signing.

### ADR-002: Modular MVVM Architecture for iOS App
- **Status:** Accepted (target architecture for Phase 1+)
- **Context:** DeskPilot will grow from a minimal scaffold to live monitoring, charts, process lists, and remote controls.
- **Decision:** Separate Views, ViewModels, Services/Networking, Models, and Keychain security helpers.
- **Consequences:** Easier testing, lower coupling, and incremental feature delivery.

### ADR-003: Windows Monitoring Agent Must Run Natively on Windows
- **Status:** Accepted (planned for Phase 2+)
- **Context:** WSL2 abstracts and isolates hardware sensors, GPU telemetry, desktop input, media keys, and host power management.
- **Decision:** Run the future PC monitoring agent natively on Windows 11 (candidate stack: Python, FastAPI, WebSockets, `psutil`), never inside WSL2.
- **Consequences:** Reliable access to real host metrics and OS controls.

### ADR-004: Documentation-First Engineering Memory
- **Status:** Accepted
- **Context:** Multiple AI coding sessions and troubleshooting cycles can lose context or repeat failed experiments.
- **Decision:** Maintain `AGENTS.md`, `docs/`, `.agents/rules/`, and `.agents/skills/` inside the repository and update them at the end of every meaningful session.
- **Consequences:** Any new agent can resume accurately while separating verified facts from unverified history.

### ADR-005: Strict Landscape-Only Orientation
- **Status:** Accepted
- **Context:** DeskPilot is designed as a dedicated iPhone 12 mini hardware control deck (`812 × 375pt` landscape), matching the Stitch **DeskPilot Hardware Deck** design system.
- **Decision:** DeskPilot operates **exclusively in landscape** (Landscape Left and Landscape Right). Portrait layouts, portrait fallbacks, and portrait bottom-navigation bars are removed.
- **Configuration Note:** `xtool.yml` / SwiftPM do not yet declare a custom `Info.plist`. To enforce landscape-only at the iOS OS level, add `UISupportedInterfaceOrientations` with only `UIInterfaceOrientationLandscapeLeft` and `UIInterfaceOrientationLandscapeRight` via `xtool`'s supported `infoPath` / `Info.plist` configuration before final release.

### ADR-006: Native Apple Liquid Glass & iOS 26 Deployment Target Recommendation
- **Status:** Proposed (pending approval to update `Package.swift`)
- **Context:** Native Apple Liquid Glass APIs (`glassEffect()`, `GlassEffectContainer`, native glass button/toolbar styles) require **iOS 26+**. The current `Package.swift` targets `.iOS(.v17)`. The test device (iPhone 12 mini) is reported on iOS 27.3.1, which supports native Liquid Glass.
- **Decision:** Recommend raising `Package.swift` minimum deployment target from `.iOS(.v17)` to `.iOS(.v26)` so DeskPilot uses official native Apple Liquid Glass APIs directly without relying on custom blur/opacity imitations.
- **Compatibility Implications:** Raising the target drops support for iOS 17–25 devices. No change has been made to `Package.swift` yet pending developer confirmation of the SDK support and minimum OS decision.
