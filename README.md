# glass

A translucent GNOME desktop for Ubuntu: blurred panel, dock and menus, with transparent
Alt+Tab, volume and workspace popups.

## Requirements

- Ubuntu 26.04 with GNOME 50 (Wayland)
- `git`

`install.sh` installs the remaining packages with `apt`, including GNOME Tweaks and Extension Manager.
The wallpaper, font and icons ship with Ubuntu.

## Install

```bash
git clone <repository-url> glass
cd glass
bash install.sh
```

Log out and back in. Then set your city in the Weather Panel preferences.

The installer replaces your current desktop settings. It first saves them, and any extension it
replaces, in `~/.local/state/glass/`.

## Undo

`bash reset.sh` returns to Ubuntu's default look. To get your previous settings back instead:

```bash
dconf load / < ~/.local/state/glass/backup-<date>/dconf.ini
```

## Contents

| Path | Purpose |
|---|---|
| `install.sh` | Installs everything |
| `settings.sh` | Desktop and extension settings |
| `reset.sh` | Returns to Ubuntu's defaults |
| `extensions/` | The exact extension versions in use |

## Extensions

| Extension | Version | License |
|---|---|---|
| [Blur my Shell](https://github.com/aunetx/blur-my-shell) | 78 | GPL-3.0 |
| [Vitals](https://github.com/corecoding/Vitals) | 86 | GPL-2.0 |
| [Weather Panel](https://github.com/attentivecoder/weatherpanel) | 11 | GPL-3.0 |
| Popup Tint | own | |
| Hide Battery Icon | own | |

Blur my Shell is pinned to version 78, because `settings.sh` and Popup Tint depend on it. Its
`metadata.json` says version 9999 so that GNOME does not update it. That is the only change
made to it here.

The third-party extensions belong to their authors and keep their own licenses.
