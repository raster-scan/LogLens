#!/bin/sh
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
exec "$HERE/LogLens.app/Contents/MacOS/LogLens"
