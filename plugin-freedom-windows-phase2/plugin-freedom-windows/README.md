# Plugin Freedom System (Windows / VST3 Port)

A Windows-native port of [TÂCHES' Plugin Freedom System](https://github.com/glittercowboy/plugin-freedom-system) — conversational, AI-assisted JUCE plugin development through Claude Code.

The original targets macOS and builds VST3 + AU via Xcode. This port targets **Windows only**, builds **VST3 only** (AU is an Apple format — there is no Windows equivalent, so it's dropped rather than faked), and compiles via **MSVC** instead of Xcode.

## Status: work in progress, built in phases

This is being ported in stages rather than all at once, so nothing here silently half-works. Check `PROGRESS.md` for what's actually functional right now versus what's still a stub.

| Phase | Contents | Status |
|---|---|---|
| 0 | Toolchain (Visual Studio + MSVC) | ✅ verified working |
| 1 | Repo skeleton, Windows `/setup` | ✅ done |
| 2 | `/dream`, `/plan` (ideation, planning, UI mockups, aesthetics) | ✅ this delivery — ported from real upstream source, not reconstructed |
| 3 | `/implement` pipeline (foundation/dsp/gui/validation agents, MSVC build) | ⏳ not started |
| 4 | Lifecycle commands, troubleshooting DB, checkpoint protocol | ⏳ not started |

`/dream` and `/plan` are now real, working Claude Code skills — not stubs. See `PROGRESS.md` for exactly what was changed versus upstream (it's a very short list).

## Requirements

- **Windows 10/11**
- **Claude Code CLI**
- **Visual Studio Community** (free) with the **"Desktop development with C++"** workload — this provides the MSVC compiler and Windows SDK that JUCE needs. Nothing else from the VS installer is required.
- Other dependencies (CMake, JUCE, pluginval, Git) are checked and where possible installed by `/setup` — see `scripts/setup-windows.ps1`.

## Why a separate repo instead of a fork

The original's build pipeline is deeply Mac-specific (Xcode toolchain calls, AU output, macOS system plugin folders). Branching that logic inside one repo risks Claude Code picking the wrong path or mixing macOS and Windows assumptions in one context. Keeping this as its own repo means every file in here is Windows-only, no dead code, no ambiguity.

## Quick start (once Phase 2+ lands)

```
/setup      # verify/install MSVC, CMake, JUCE, pluginval, Git
/dream      # brainstorm — creative brief, parameter spec, UI mockups
/plan       # DSP architecture + implementation plan
/implement  # build the plugin (Windows/MSVC/VST3)
```

## License

MIT, same as upstream.
