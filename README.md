# LogLens

A portable, zero-dependency macOS Unified Log viewer and interpreter. Inspect and understand macOS logs without using the `log` CLI, Console.app, Python, Homebrew, or Xcode Command Line Tools—built entirely with guaranteed macOS system tools (`/bin/sh`, `/usr/bin/osascript`, `/usr/bin/log`, `/usr/bin/awk`, `/usr/bin/sed`, and `/usr/bin/open`).

## Portable Single-Folder Layout

Unzip `LogLens-Portable-macOS.zip` anywhere—your Desktop, Applications, an external SSD, or a USB flash drive:

```text
LogLens/
├── LogLens.app          # Double-clickable macOS app bundle
├── LogLens.command      # Fallback Terminal launcher
└── LogLens-Data/        # Self-contained reports, exports, and launch.log
```

If launched from a read-only volume, `LogLens-Data` automatically falls back to `/tmp/LogLens-Data`. Nothing is written to `~/Library`.

## Features

- **Native 3-Step Picker:**
  1. **Source:** Live Local Mac, `.logarchive` file picker, or auto-detected `.logarchive` bundles placed in `LogLens/` or `LogLens/LogLens-Data/`.
  2. **Time Range:** Last 15 min, 1 hour, 6 hours, or 24 hours.
  3. **Focus Preset:** All (Filtered), Errors & Faults, Crashes, Network / Wi-Fi, Security / Auth, or Kernel / Hardware.
- **Noise Filtering & Search:** Automatically hides routine background chatter (`runningboardd`, `dasd`, `analyticsd`, `cfprefsd`, etc.) while keeping all `Error` and `Fault` entries, with instant keyword, process, subsystem, and severity filters.
- **Plain-English Context:** Built-in pattern explanations for common macOS errors (`EXC_BAD_ACCESS`, TCC privacy denials, `trustd`/TLS checks, sandbox denials, Wi-Fi/DNS, `-1009`/`-1001`) plus drag-and-drop `.json` support and JSON export.
- **Key-Free Gemini Side Window:** Click **Copy & Open Gemini Side Window** (or **Ask Gemini** on any `Error`/`Fault` row) to copy a compact, deduplicated prompt and open `gemini.google.com/app` in a side-by-side window—no API key required. An optional collapsed **Direct API Key** section also supports free-tier Google AI Studio keys (`gemini-3.8-flash`, `gemini-3.5-flash-lite`, `gemini-4-hydrogen`).

## First-Launch Gatekeeper Instructions

Because `LogLens.app` is unsigned, macOS may quarantine the downloaded zip:
- **Finder:** Right-click **LogLens.app** → **Open**, or go to **System Settings → Privacy & Security → Open Anyway**.
- **Terminal:** Run `xattr -cr LogLens` on the unzipped folder.

If needed, double-click **LogLens.command** or check `LogLens-Data/launch.log` for launch diagnostics.
