#!/bin/sh
# ==============================================================================
# LogLens.command — Terminal Fallback Launcher
# ==============================================================================
# macOS Gatekeeper or LaunchServices can occasionally block double-clicking an
# unsigned .app bundle in Finder. Double-clicking this .command file opens it
# in Terminal and delegates directly to LogLens.app/Contents/MacOS/LogLens
# using a relative path, so it works from any folder or USB drive.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
exec "$HERE/LogLens.app/Contents/MacOS/LogLens"
