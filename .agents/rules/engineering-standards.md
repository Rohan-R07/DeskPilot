# Rule: Engineering Standards

- Write clean, idiomatic, maintainable native Swift.
- Follow modular architecture and MVVM where appropriate.
- Separate UI (SwiftUI Views), state/logic (ViewModels), networking (Services), and data models.
- Prefer `async`/`await` (Swift Concurrency) over completion handlers.
- Handle errors explicitly and surface meaningful states in the UI.
- Avoid force unwraps (`!`) unless strictly justified.
- Avoid unnecessary third-party dependencies and premature abstractions.
- Preserve existing working functionality; make minimal, focused changes.
- Verify changes with actual builds/checks before claiming they work.
