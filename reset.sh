#!/bin/sh
# Resets the desktop look & feel to Ubuntu's factory defaults.
# Third-party extensions (Blur my Shell, weather, hide-battery-icon, Vitals) are disabled, not uninstalled,
# and their settings are kept. Undo with install.sh.
set -e
dconf reset -f /org/gnome/desktop/interface/
dconf reset -f /org/gnome/desktop/background/
dconf reset -f /org/gnome/desktop/wm/preferences/
dconf reset -f /org/gnome/desktop/wm/keybindings/
dconf reset -f /org/gnome/mutter/
dconf reset -f /org/gnome/settings-daemon/plugins/color/
dconf reset -f /org/gnome/settings-daemon/plugins/media-keys/
dconf reset -f /org/gnome/shell/keybindings/
dconf reset -f /org/gnome/shell/ubuntu/
dconf reset -f /org/gnome/shell/extensions/dash-to-dock/
dconf reset -f /org/gnome/shell/extensions/ding/
dconf reset /org/gnome/desktop/screensaver/picture-uri
dconf reset /org/gnome/shell/enabled-extensions
dconf reset /org/gnome/shell/disabled-extensions
echo "Done. Log out and back in for every change to apply."
