---
description: Validate and configure system dependencies for Windows (first-time setup)
---

# /setup

Run the Windows dependency check before doing anything else in this system.

1. Run `scripts/setup-windows.ps1` in PowerShell.
2. Report the summary table to the user in plain language — which dependencies are present, which are missing, and for anything missing, the exact next action (a link to download, or note that winget already attempted an install and the user should re-run `/setup` after it finishes).
3. Do not proceed to suggesting `/dream` unless MSVC, CMake, and Git all show OK. pluginval can be missing at this stage — it's only needed later for `/test` and the validation-agent, not for ideation.
4. If MSVC shows MISSING, be direct that this is not something the script can fix automatically and the user needs to install Visual Studio Community with the "Desktop development with C++" workload manually, then re-run `/setup`.
5. Once everything required is OK, tell the user they can run `/dream` to start.

Note: unlike the macOS original, this does not check for or install JUCE itself — JUCE is fetched automatically by CMake (see top-level `CMakeLists.txt`) the first time a plugin is built, so there's nothing to validate here.
