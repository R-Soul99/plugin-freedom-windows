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

## Phase 2 — /dream, /plan (done)
- [x] `plugin-ideation` — ported verbatim from upstream, no macOS coupling found
- [x] `plugin-planning` — ported verbatim from upstream, no macOS coupling found
- [x] `ui-mockup` — ported verbatim; this skill already had Windows/WebView2 vs macOS/WebKit branching built in upstream (`ui-design-rules.md` Rule 14), so no rewrite was needed there. One real edit: `assets/integration-checklist-template.md` had a hardcoded macOS install path (`~/Library/Audio/Plug-Ins/VST3/`) — replaced with the Windows VST3 path (`%COMMONPROGRAMFILES%\VST3`) via PowerShell.
- [x] `aesthetic-dreaming` and `ui-template-library` — pulled in too since `/dream`'s menu invokes them directly; both ported verbatim, no macOS coupling found.
- [x] `.claude/aesthetics/` (existing template library data) and `.claude/preferences.json` copied over. **Note:** the source repo's `preferences.json` had `workflow.mode` set to `"express"` — that was the original author's personal setting from active use, not upstream's documented default, so it's been reset to `"manual"` here to match the documented default behavior.
- [ ] **Open question, not yet resolved:** `plugin-planning/references/git-operations.md` contains bash heredoc syntax (`git commit -m "$(cat <<'EOF' ... )"`) for multi-line commit messages. This needs actual bash to execute, not plain PowerShell/cmd. Git for Windows ships Git Bash alongside `git`, and Claude Code's bash tool on Windows typically shells out to it — so this will likely work unmodified, but it hasn't been verified against a live Claude Code session yet. Flag if you hit a git commit step that fails.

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
