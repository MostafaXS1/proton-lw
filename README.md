# Proton LW

<p align="center"><img src="assets/icon.png" width="160" alt="Proton LW logo"></p>

**Run Windows games and programs like a native `.exe`, no launcher, no
prefix juggling.**

Proton LW installs one small Bash runner (`proton`) around GE-Proton.
After a one-time setup it stays out of your way: download an `.exe`,
double-click it (or run it from the terminal), and it just runs, in one
shared Windows environment that behaves like a normal part of your home
folder. Installed apps appear in your desktop's app menu like native apps.

Dead simple after setup. Stupid lightweight: one Bash script, no daemon,
no account, no library, no database, everything lives in plain files
under your home directory, and nothing ever needs root.

> **Status:** first public pre-release (0.0.1.1). Tested primarily on
> KDE/Fedora-class systems; other desktops/distros should work (the
> terminal UI needs only Bash), but please report what breaks.

## Install (one line)

```sh
curl -fsSL https://github.com/MostafaXS1/proton-lw/releases/download/v0.0.1.1/proton-install -o proton-install && chmod +x proton-install && ./proton-install
```

## Highlights

- **One shared Windows prefix** under your home folder, asked about during
  setup (default `~/windows-drive`) — no per-game prefix juggling.
- **Double-click friendly:** with the optional KDE setup, `.exe`/`.msi`
  files open with Proton, and installed Windows apps appear in your start
  menu like native apps.
- **Per-app profiles, CLI overrides:** `--arg:` flags,
  `--env KEY=VALUE`, and `proton profile edit` for per-game tweaks.
- **Steam game detection:** ProtonFixes gets the right game ID from your
  Steam libraries (or force it with `--arg:force_id=NNNNN`).
- **Reversible and root-free:** every integration has an undo that
  preserves your later changes; nothing runs in the background.

## Install

```sh
# download proton-install from the latest release, then:
chmod +x proton-install
./proton-install
```

The installer is interactive but every prompt has a safe default, pressing
Enter through it works. It will ask where your Windows prefix should live
(default: `~/windows-drive`, always under your home folder), install the
`proton` script to `~/.local/bin`, and optionally download GE-Proton and
set up desktop integration. Non-interactive runs (`./proton-install </dev/null`)
take all defaults. Step 8 also creates a **“Proton settings”** shortcut
on your Desktop and in the app menu (using the Proton LW icon) that
opens the management GUI.

When YAD is available the installer uses graphical dialogs; otherwise it
uses its built-in terminal UI. YAD is optional, the installer will say so
and can show you the one-line package-manager command.

## Use

```sh
proton /path/to/game.exe                 # run it
proton ~/Downloads/setup.exe             # installers sync shortcuts afterwards
proton app /path/to/game.exe             # alias form
proton /path/to/game.exe --arg:controller,dxvk_fps
proton /path/to/game.exe --env DXVK_HUD=fps --env WINE_FULLSCREEN_FSR=1
proton manage                            # GUI/TUI management window
proton help                              # full option list
```

Double-clicking `.exe`/`.msi` files in your file manager can run them via
Proton too (`proton setup-kde apply`), and Windows apps installed into the
shared prefix show up in your start menu automatically
(`proton setup-kde sync-shortcuts`).

## Design

- **One shared prefix** (`~/windows-drive` by default): a single persistent
  Windows environment. No per-app prefixes, no launchers-within-launchers.
- **Per-app profiles, not prefixes:** `proton profile edit /path/to/app.exe`
  stores per-app env/flags in `~/.config/proton/apps/`.
- **Optional things stay optional:** YAD, MangoHud, vkBasalt, GameMode,
  python3 (faster `.lnk` parsing), and KDE tools are detected if present
  and never required. Core needs are Bash + coreutils.
- **Reversible everything:** KDE associations, folder links, themes and
  synced shortcuts all have `undo` paths that preserve your later changes.
- **No sudo, ever.** The installer and runner operate only under `$HOME`.

## How this compares to other game launchers

Launchers such as **Heroic**, **Lutris**, **Bottles** and **Steam** are
excellent at managing *libraries*: store accounts, artwork, per-game
runners and isolated prefixes per title. Proton LW deliberately does
none of that. It is not a launcher at all, it is a *runner* for the
executable you already have.

| | Proton LW | Heroic / Lutris / Bottles | Steam (as a launcher) |
|---|---|---|---|
| Main job | Run any `.exe`/`.msi` you downloaded | Manage a game library across stores/runners | Store, library and online play |
| Prefixes | **One shared prefix** for everything | One prefix per game | One compatdata prefix per game |
| Library / accounts / store | None, by design | Yes | Yes |
| After setup | Double-click the exe in your file manager | Add/import games inside the launcher | Add games inside Steam |
| Per-app tweaks | Profile file + `--arg:` / `--env` on the command line | Per-game settings screens | Per-game launch options |
| Footprint | One Bash script, no daemon, no database | Full GUI application | Full game client |
| Windows (non-game) apps | First-class: any Windows program | Possible, but games are the focus | Games are the focus |

If you want store integration, library sync or strict per-game isolation,
use a launcher, they are very good at it. Proton LW complements them:
it handles the loose `.exe` in your Downloads folder, the installer from a
friend, the old Windows utility, with zero library to maintain.

### The end goal

Make running Windows games and programs **as seamless as running an exe**:
download it, double-click it, it installs, it shows up in your start menu,
and you forget Proton LW exists. Install once, configure once, in one
shared Windows environment that feels like a normal part of your machine,
not a collection of disposable per-game sandboxes managed through yet
another application. Dead simple after setup, and stupid lightweight:
a single script, plain files under your home folder, nothing running in
the background, nothing phoning home, and every integration reversible.

## Updating / removing

Proton LW checks for its own updates in the background at most once
every 8 hours, shortly *after* a launch (it never blocks or affects the
launch itself). When a new release exists it offers a dialog: **Update**,
**Ignore for 8 hours**, or **Always ignore** (the choice is remembered in
`~/.config/proton/`; opt out entirely with `PROTON_NO_UPDATE_CHECK=1`).

```sh
proton update          # update Proton LW itself from GitHub (bare/self)
proton update ge       # latest GE-Proton (previous versions are kept)
proton update -valve   # latest Valve Proton
proton list            # installed GE-Proton versions
proton switch 11-1     # activate an older version
proton uninstall       # remove Proton's integration (keeps prefix/games)
proton uninstall --purge   # also remove Proton's settings/state
```

## Requirements

- Linux with Bash (the runner is a single Bash script).
- Internet + `curl` only when downloading GE-Proton.
- Optional: `yad` (dialogs), `python3` (shortcut parsing), KDE Plasma
  tools (file-manager integration), MangoHud/vkBasalt/GameMode (if you
  want those extras).

## Development

Everything lives in the single `proton-install` file: the installer, and
the complete `proton` runner embedded inside it (between the
`BEGIN/END EMBEDDED PROTON SCRIPT` markers). Edit there, run the installer
again to apply. `proton doctor` checks for drift between the installed
script and the embedded copy.

## Packages (RPM / DEB)

Pre-built packages are in `dist/` (build artifacts, not committed):

- `proton-script-0.0.1.1-1.fc44.noarch.rpm`, Fedora/RHEL family
- `proton-script_0.0.1.1_all.deb`, Debian/Ubuntu family

Both install the standalone runner as `/usr/bin/proton` and **require
`yad`** (graphical dialogs; the runner still falls back to a terminal UI
without it at runtime), plus `bash`, `coreutils`, `curl`, `tar`, `gzip`
and `file`. python3, MangoHud, vkBasalt and GameMode stay optional.

Rebuild them from the committed packaging sources:

```sh
./build-rpm.sh                  # RPM only (needs rpmbuild)
./build-deb.sh                  # DEB only (needs dpkg-deb)
./packaging/build-packages.sh   # both, via the two scripts above
```

Repository layout: `proton-install` is the one-file installer (source of
truth; `bin/proton` is extracted from its embedded copy at build time),
`bin/` holds the standalone runner, `packaging/` holds the RPM spec, the
Debian control file and the build script.

## License

MIT, see [LICENSE](LICENSE).
