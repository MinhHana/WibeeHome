# AGENTS.md

## Cursor Cloud specific instructions

### What this repo is

Two standalone native **iOS** apps written in **Swift** (no backend, DB, or network services):

- **WibeeHome** (repo root `*.swift`): UIKit mortgage/loan calculator. Ships only loose
  `.swift` files — there is **no `.xcodeproj`, Storyboard, or `Info.plist`** committed, and
  `ViewController.swift` / `wibeehome.swift` are two variant copies of the same controller. Not
  buildable as-is without recreating an Xcode UIKit project.
- **TaskProgress** (`TaskProgress/`): SwiftUI task-progress tracker with local JSON persistence.
  This is the cleanly-structured product; it uses **XcodeGen** (`TaskProgress/project.yml`) to
  generate its Xcode project. See `TaskProgress/README.md` for the canonical macOS build steps.

### Hard platform limitation (read first)

Building/running/UI-testing the actual apps requires **macOS + Xcode 15+ and the iOS 17+
Simulator**. This Cloud Agent VM is **Linux x86_64**, where Apple frameworks (`UIKit`, `SwiftUI`,
`Combine`) do **not** exist, so the apps **cannot be built or run here**. Do not attempt an iOS
Simulator or `xcodebuild` on this VM — they are unavailable.

### What IS available on Linux (installed in the VM snapshot)

- **Swift 6.1.2 for Linux** at `/opt/swift`, on `PATH` as `swift` / `swiftc`
  (symlinked into `/usr/local/bin`). Runtime libs (`libncurses6`, `libpython3.12`, etc.) are
  installed via apt. This gives Swift *tooling* only — not Apple SDK frameworks.

Useful checks that work on Linux:

- **Syntax verification of any file** (no Apple SDK needed):
  `swift -frontend -parse <file>.swift` — all current files parse OK.
- **Run the pure-Foundation domain logic** of TaskProgress. `Models.swift` computes
  `progress` / `progressPercent` / `completedCount` and is `Codable`; it only touches `SwiftUI`
  for `StepStatus.color`. It can be compiled/run on Linux against a tiny shim module that stubs
  the `Color` symbol (compile `Models.swift` with `-I <dir> -L <dir> -l<shim>` where the shim
  emits a `SwiftUI` module exposing `struct Color`). This was used to verify progress math and
  JSON round-trips run correctly.

### Non-obvious gotchas

- `TaskStore.swift`'s `init()` calls `TaskStore.load(from: fileURL)` (an *instance* computed
  property) before `tasks` is initialized. Swift's definite-initialization rejects this on **any**
  platform (`'self' used ... before all stored properties are initialized`), so `TaskStore.swift`
  will not compile as-is even on macOS. It needs a small reorder (compute the file URL statically
  or set `tasks` first) before it will build. This is latent because the repo ships no built
  Xcode project.
- `.iso8601` date encoding (used by `TaskStore`) drops sub-second precision, so a
  encode→decode round-trip is not `==` on raw `Date` fields; compare semantic fields instead.
