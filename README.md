# LogLens

Zero-dependency, portable macOS Unified Log interpreter with plain-English explanations and optional free-tier Gemini AI analysis.

## Features
- **100% Built-In macOS Tools Only:** Uses `/bin/sh`, `/usr/bin/osascript`, `/usr/bin/log`, `/usr/bin/awk`, `/usr/bin/sed`, and `/usr/bin/open` (no Python, Homebrew, or Xcode CLT required).
- **Portable Single-Folder Layout:** Run from any folder, external SSD, or USB drive (`LogLens/LogLens.app`, `LogLens/LogLens.command`, and `LogLens/LogLens-Data/`).
- **Native 3-Step Picker:** Choose Live Local Mac or `.logarchive` (auto-detected alongside the app), time range (15m / 1h / 6h / 24h), and focus preset (Errors & Faults, Crashes, Network/Wi-Fi, Security/Auth, Kernel/Hardware).
- **Interactive Browser Report:** Filter by keyword, process, subsystem, or severity (`Fault`, `Error`, `Default`, `Info`), hide routine background chatter, and inspect plain-English error explanations.
- **Free-Tier Gemini AI Integration:** Paste a free Google AI Studio API key (`gemini-3.8-flash`, `gemini-3.5-flash-lite`, `gemini-4-hydrogen`) or use **Copy Prompt for Gemini**.

## Quick Start
1. Download and unzip `LogLens-Portable-macOS.zip`.
2. Right-click **LogLens.app** -> **Open** (or run `xattr -cr LogLens/` in Terminal to clear Gatekeeper quarantine).
3. Follow the 3-step prompt to generate and open `LogLens-Data/LogLens-Report.html`.
