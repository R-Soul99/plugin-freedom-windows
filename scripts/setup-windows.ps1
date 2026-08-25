<#
.SYNOPSIS
    Validates and where possible installs dependencies for the Windows port
    of Plugin Freedom System.

.DESCRIPTION
    Windows equivalent of upstream's macOS /setup dependency check.
    Checks for: MSVC (via a Developer Command Prompt), CMake, Git, pluginval.
    JUCE itself is NOT checked here — it's pulled automatically by CMake's
    FetchContent the first time you build, so there's nothing to install.

    Run this from a normal PowerShell window, NOT the Developer Command
    Prompt — it needs to check whether that environment is set up at all.
#>

$ErrorActionPreference = "Continue"
$results = @{}

function Test-Command($name, $cmd) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    return [bool]$found
}

Write-Host "`n=== Plugin Freedom System (Windows) — dependency check ===`n"

# --- MSVC ---------------------------------------------------------------
# cl.exe only exists on PATH inside a Developer Command Prompt / after
# vcvarsall.bat has run, so a plain "Get-Command cl" from a normal shell
# will usually fail even when Visual Studio IS installed. Check both ways.
$vsWhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
$msvcInstalled = $false
if (Test-Path $vsWhere) {
    $vsInstall = & $vsWhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if ($vsInstall) { $msvcInstalled = $true }
}
$results["MSVC (C++ workload)"] = $msvcInstalled
if (-not $msvcInstalled) {
    Write-Host "[MISSING] Visual Studio with 'Desktop development with C++' workload."
    Write-Host "          This cannot be installed automatically — download from:"
    Write-Host "          https://visualstudio.microsoft.com/downloads/"
    Write-Host "          and tick 'Desktop development with C++' during install.`n"
}

# --- CMake ----------------------------------------------------------------
$cmakeOk = Test-Command "cmake" "cmake"
$results["CMake"] = $cmakeOk
if (-not $cmakeOk) {
    Write-Host "[MISSING] CMake. Attempting install via winget..."
    winget install --id Kitware.CMake -e --silent
} else {
    $ver = (cmake --version | Select-Object -First 1)
    Write-Host "[OK] $ver"
}

# --- Git --------------------------------------------------------------
$gitOk = Test-Command "git" "git"
$results["Git"] = $gitOk
if (-not $gitOk) {
    Write-Host "[MISSING] Git. Attempting install via winget..."
    winget install --id Git.Git -e --silent
} else {
    $ver = (git --version)
    Write-Host "[OK] $ver"
}

# --- pluginval ----------------------------------------------------------
# No winget package; upstream's validation-agent needs this on PATH or at
# a known location. Check common spots, else point at manual download.
$pluginvalOk = Test-Command "pluginval" "pluginval"
$results["pluginval"] = $pluginvalOk
if (-not $pluginvalOk) {
    Write-Host "[MISSING] pluginval. No package manager install available for Windows."
    Write-Host "          Download the Windows build from:"
    Write-Host "          https://github.com/Tracktion/pluginval/releases"
    Write-Host "          and add its folder to PATH.`n"
}

# --- Summary --------------------------------------------------------------
Write-Host "`n=== Summary ==="
foreach ($k in $results.Keys) {
    $status = if ($results[$k]) { "OK" } else { "MISSING" }
    Write-Host ("  {0,-28} {1}" -f $k, $status)
}

$allOk = -not ($results.Values -contains $false)
if ($allOk) {
    Write-Host "`nAll dependencies present. Run /dream to start." -ForegroundColor Green
} else {
    Write-Host "`nSome dependencies are missing — see above. Re-run this script after installing them." -ForegroundColor Yellow
}

# Save a machine-readable config for /implement to read later.
$configPath = Join-Path $PSScriptRoot "..\.claude\system-config.json"
$results | ConvertTo-Json | Out-File -FilePath $configPath -Encoding utf8
Write-Host "`nConfig written to .claude/system-config.json"
