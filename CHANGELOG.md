# Changelog

## 0.0.1.1

- Added global **default launch args** (`PROTON_DEFAULT_ARGS`), editable in
  the GUI and TUI Config sections and applied on every launch under
  per-app profiles and CLI options.
- Help layout polish (no banner, constant description columns) and YAD
  windows now carry the Proton LW icon.

## 0.0.1 — first public pre-release

The first public snapshot of proton-script: a single-file Bash installer
and runner that makes Windows executables feel like native apps on Linux,
with one shared prefix and no launcher/library baggage.

Highlights:

- One persistent shared Windows prefix (asked about at install time,
  always under `$HOME`); per-app profiles instead of per-app prefixes.
- YAD dialogs when available, full terminal UI otherwise (with automatic
  fallback); optional YAD recommendation during CLI installs.
- GE-Proton version management: staged/atomic installs, versioned
  directories with a `GE-Proton-latest` pointer, safe `switch`/`download`/`update`.
- Launch options via `--arg:` (FSR, HDR, DXVK/VKD3D controls, MangoHud,
  fixes) and generic `--env KEY=VALUE`, with CLI > profile > defaults precedence.
- KDE integration: double-click `.exe`/`.msi` association, right-click
  "Make shortcut", start-menu sync from real `.lnk` parsing (count-prefixed
  StringData, IDList reconstruction), XDG folder sharing with merge-safe
  undo, and KDE theme sync — all surgical and reversible.
- Safe process handling (`killall` matches only this prefix by default),
  `doctor` diagnostics, man page and shell completions.
- No root, no background service, no accounts; optional tools are detected,
  never required.

Known limitations are documented in the pre-release audit notes; testing
so far is primarily on KDE/Fedora-class systems.
