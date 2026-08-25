# Port Progress

Tracks what's real versus stub in this Windows port. Update this whenever a phase completes.

## Phase 0 — Toolchain
- [ ] Visual Studio Community + "Desktop development with C++" installed
- [ ] `cl` verified from a Developer Command Prompt

## Phase 1 — Skeleton (this delivery)
- [x] Folder structure mirrors upstream, macOS-only pieces removed
- [x] README explains scope and status
- [x] `scripts/setup-windows.ps1` — checks for MSVC, CMake, Git, JUCE; offers winget installs
- [x] `.claude/commands/setup.md` — Claude Code wrapper for the above
- [x] `CMakeLists.txt` — base JUCE config, VST3-only, MSVC generator
- [x] `.gitignore` — build artifacts, JUCE cache, VS clutter

## Phase 2 — /dream, /plan (not started)
- [ ] Port `.claude/skills/plugin-ideation/` (creative brief, parameter spec, UI mockups) — no OS-specific logic expected, should port near-verbatim
- [ ] Port `.claude/skills/plugin-planning/` (DSP architecture, implementation plan) — same, low OS coupling
- [ ] Port `.claude/skills/ui-mockup/`

## Phase 3 — /implement pipeline (not started)
- [ ] `foundation-shell-agent` — CMake/project scaffolding, rewritten for MSVC generator instead of Xcode generator
- [ ] `dsp-agent` — mostly portable C++, verify no macOS-only APIs assumed
- [ ] `gui-agent` — JUCE WebView on Windows uses WebView2 (Edge-based) instead of macOS WKWebView; needs WebView2 runtime dependency and different embed code path
- [ ] `validation-agent` — pluginval on Windows (separate binary from macOS build), VST3-only checks, no AU checks
- [ ] `scripts/build-and-install.ps1` — PowerShell rewrite of the 7-phase `build-and-install.sh`, targeting `cmake --build` with MSVC, installing to `%COMMONPROGRAMFILES%\VST3`

## Phase 4 — Lifecycle & polish (not started)
- [ ] `/install-plugin`, `/uninstall`, `/destroy`, `/clean`, `/reset-to-ideation`
- [ ] `troubleshooting/patterns/juce8-critical-patterns.md` — needs Windows-specific entries (WebView2 quirks, MSVC warnings JUCE triggers, VST3 SDK path issues) — this will mostly get populated organically as real build failures happen, same philosophy as upstream
- [ ] Checkpoint protocol / `.continue-here.md` state tracking
