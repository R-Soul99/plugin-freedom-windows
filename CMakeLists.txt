cmake_minimum_required(VERSION 3.22)

project(PluginFreedomSystemWindows VERSION 0.1.0)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ---------------------------------------------------------------------------
# JUCE
#
# Upstream (macOS) expects a locally installed JUCE via Xcode-integrated
# tooling. On Windows we pull JUCE via FetchContent so /setup doesn't need
# to guess an install location — one less manual step for a Windows user
# who is new to this kind of toolchain.
# ---------------------------------------------------------------------------
include(FetchContent)
FetchContent_Declare(
    JUCE
    GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
    GIT_TAG        8.0.4
    GIT_SHALLOW    TRUE
)
FetchContent_MakeAvailable(JUCE)

# ---------------------------------------------------------------------------
# MSVC-specific settings
#
# Xcode generator settings from upstream (ARCHS, MACOSX_DEPLOYMENT_TARGET
# etc.) have no Windows equivalent and are intentionally absent here.
# ---------------------------------------------------------------------------
if (MSVC)
    add_compile_options(/MP)   # parallel compilation within a single TU set
    add_compile_definitions(_CRT_SECURE_NO_WARNINGS)
endif()

# ---------------------------------------------------------------------------
# Plugin subdirectories
#
# Each plugin created via /dream + /implement lives in plugins/<Name>/ with
# its own CMakeLists.txt (added by foundation-shell-agent in Phase 3).
# This file just aggregates whatever plugin directories exist so a single
# top-level build can build all of them.
# ---------------------------------------------------------------------------
file(GLOB PLUGIN_DIRS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}/plugins ${CMAKE_CURRENT_SOURCE_DIR}/plugins/*)
foreach(PLUGIN_DIR ${PLUGIN_DIRS})
    if (IS_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/plugins/${PLUGIN_DIR})
        if (EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/plugins/${PLUGIN_DIR}/CMakeLists.txt)
            add_subdirectory(plugins/${PLUGIN_DIR})
        endif()
    endif()
endforeach()

# ---------------------------------------------------------------------------
# Reference for foundation-shell-agent (Phase 3):
# each plugin's CMakeLists.txt should call juce_add_plugin() with
#     FORMATS VST3
# only — no AU, no AAX unless you separately own an AAX SDK license.
# Output copy dir should target:
#     $ENV{COMMONPROGRAMFILES}/VST3
# via juce_add_plugin's COPY_PLUGIN_AFTER_BUILD TRUE, which JUCE already
# handles per-platform correctly on Windows.
# ---------------------------------------------------------------------------
