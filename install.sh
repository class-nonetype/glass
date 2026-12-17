#!/bin/bash
# Installs the extensions and applies the desktop settings. Run as your normal user, not root.
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(id -u)" -eq 0 ]; then
    echo "Run this without sudo; it asks for your password when needed." >&2
    exit 1
fi

version="$(gnome-shell --version | grep -oE '[0-9]+' | head -n 1)"
if [ "$version" != 50 ]; then
    echo "Made for GNOME 50, but this is GNOME $version. Extensions may not load." >&2
    read -rp "Continue anyway? [y/N] " answer
    [[ "$answer" == [yY]* ]] || exit 1
fi

sudo apt-get install -y dconf-cli gir1.2-gtop-2.0 gnome-tweaks gnome-shell-extension-manager

# Keep the current settings and any extension about to be replaced
backup="$HOME/.local/state/glass/backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$backup/extensions"
dconf dump / > "$backup/dconf.ini"

target="$HOME/.local/share/gnome-shell/extensions"
mkdir -p "$target"
for source in extensions/*/; do
    name="$(basename "$source")"
    if [ -e "$target/$name" ]; then
        mv "$target/$name" "$backup/extensions/"
    fi
    cp -r "$source" "$target/$name"
done

sh settings.sh
echo "Backup of the previous setup: $backup"
