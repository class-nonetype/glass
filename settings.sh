#!/bin/sh
# Applies the desktop settings. Run through install.sh, which copies the extensions first.
set -e
dconf reset -f /org/gnome/desktop/interface/
dconf load /org/gnome/desktop/interface/ <<'DCONF_DUMP_END'
[/]
accent-color='orange'
clock-show-weekday=true
color-scheme='default'
cursor-theme='Yaru'
enable-animations=true
enable-hot-corners=true
gtk-theme='Yaru'
icon-theme='Yaru'
show-battery-percentage=false
DCONF_DUMP_END
dconf reset -f /org/gnome/desktop/background/
dconf load /org/gnome/desktop/background/ <<'DCONF_DUMP_END'
[/]
picture-options='zoom'
picture-uri='file:///usr/share/backgrounds/endycal-Flying_Boxes_Light.png'
picture-uri-dark='file:///usr/share/backgrounds/endycal-Flying_Boxes_Dark.png'
primary-color='#000000000000'
secondary-color='#000000000000'
DCONF_DUMP_END
dconf reset -f /org/gnome/desktop/wm/preferences/
dconf load /org/gnome/desktop/wm/preferences/ <<'DCONF_DUMP_END'
[/]
num-workspaces=2
DCONF_DUMP_END
dconf reset -f /org/gnome/desktop/wm/keybindings/
dconf load /org/gnome/desktop/wm/keybindings/ <<'DCONF_DUMP_END'
[/]
switch-to-workspace-1=['<Super>1']
switch-to-workspace-2=['<Super>2']
switch-to-workspace-3=['<Super>3']
switch-to-workspace-4=['<Super>4']
DCONF_DUMP_END
dconf reset -f /org/gnome/mutter/
dconf load /org/gnome/mutter/ <<'DCONF_DUMP_END'
[/]
dynamic-workspaces=false
edge-tiling=false

[keybindings]
toggle-tiled-left=@as []
toggle-tiled-right=@as []
DCONF_DUMP_END
dconf reset -f /org/gnome/settings-daemon/plugins/color/
dconf load /org/gnome/settings-daemon/plugins/color/ <<'DCONF_DUMP_END'
[/]
night-light-enabled=false
night-light-schedule-automatic=true
DCONF_DUMP_END
dconf reset -f /org/gnome/settings-daemon/plugins/media-keys/
dconf load /org/gnome/settings-daemon/plugins/media-keys/ <<'DCONF_DUMP_END'
[/]
custom-keybindings=['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/']

[custom-keybindings/custom0]
binding='<Super>Return'
command='ptyxis --new-window'
name='Terminal'
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/keybindings/
dconf load /org/gnome/shell/keybindings/ <<'DCONF_DUMP_END'
[/]
switch-to-application-1=@as []
switch-to-application-2=@as []
switch-to-application-3=@as []
switch-to-application-4=@as []
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/ubuntu/
dconf load /org/gnome/shell/ubuntu/ <<'DCONF_DUMP_END'
[/]
color-scheme='default'
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/extensions/dash-to-dock/
dconf load /org/gnome/shell/extensions/dash-to-dock/ <<'DCONF_DUMP_END'
[/]
apply-custom-theme=false
background-opacity=0.80000000000000004
click-action='focus-minimize-or-appspread'
dash-max-icon-size=32
disable-overview-on-startup=true
dock-fixed=false
dock-position='BOTTOM'
extend-height=false
height-fraction=0.90000000000000002
hot-keys=false
preferred-monitor=-2
preferred-monitor-by-connector='eDP-1'
show-mounts=false
show-mounts-network=false
show-mounts-only-mounted=true
show-trash=false
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/extensions/ding/
dconf load /org/gnome/shell/extensions/ding/ <<'DCONF_DUMP_END'
[/]
check-x11wayland=true
icon-size='tiny'
show-home=false
show-network-volumes=true
show-volumes=false
use-nemo=true
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/extensions/blur-my-shell/
dconf load /org/gnome/shell/extensions/blur-my-shell/ <<'DCONF_DUMP_END'
[/]
pipelines={'pipeline_default': {'name': <'Default'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_000000000000'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.59999999999999998>}>}>]>}, 'pipeline_default_light': {'name': <'Default (Light mode)'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_default_light_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <1>}>}>, <{'type': <'color'>, 'id': <'effect_default_light_color'>, 'params': <{'color': <(1.0, 1.0, 1.0, 0.80000000000000004)>, 'blend_mode': <3>}>}>]>}, 'pipeline_liquid_glass': {'name': <'Liquid Glass'>, 'effects': <[<{'type': <'luminosity'>, 'id': <'effect_liquid_glass_luminosity'>, 'params': <{'saturation_multiplicator': <1.1000000000000001>}>}>, <{'type': <'refraction'>, 'id': <'effect_liquid_glass_refraction'>, 'params': <{'tint': <0>}>}>, <{'type': <'noise'>, 'id': <'effect_liquid_glass_noise'>, 'params': <{'noise': <0.10000000000000001>}>}>]>}, 'pipeline_vapor_glass': {'name': <'Vapor Glass'>, 'effects': <[<{'type': <'luminosity'>, 'id': <'effect_vapor_glass_luminosity'>, 'params': <{'saturation_multiplicator': <1.1000000000000001>}>}>, <{'type': <'wave'>, 'id': <'effect_vapor_glass_wave'>, 'params': <@a{sv} {}>}>, <{'type': <'refraction'>, 'id': <'effect_vapor_glass_refraction'>, 'params': <{'tint': <0>}>}>, <{'type': <'noise'>, 'id': <'effect_vapor_glass_noise'>, 'params': <{'noise': <0.10000000000000001>}>}>]>}, 'pipeline_classic_light_background': {'name': <'Classic Light Background'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_classic_light_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.59999999999999998>}>}>, <{'type': <'color'>, 'id': <'effect_classic_light_color'>, 'params': <{'color': <(1.0, 1.0, 1.0, 0.25)>, 'blend_mode': <17>}>}>]>}, 'pipeline_classic_dark_background': {'name': <'Classic Dark Background'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_classic_dark_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.59999999999999998>}>}>, <{'type': <'color'>, 'id': <'effect_classic_dark_color'>, 'params': <{'color': <(0.40000000000000002, 0.40000000000000002, 0.40000000000000002, 0.34999999999999998)>, 'blend_mode': <17>}>}>]>}, 'pipeline_1dfcc76e-8abe-469e-b9c1-1fad164b8ac8': {'name': <'New pipeline'>, 'effects': <@av []>}, 'pipeline_ubuntu_orange': {'name': <'Ubuntu Orange'>, 'effects': <[<{'type': <'dual_kawase_blur'>, 'id': <'effect_orange_blur'>, 'params': <{'unscaled_radius': <30>, 'brightness': <0.90000000000000002>}>}>, <{'type': <'color'>, 'id': <'effect_orange_tint'>, 'params': <{'color': <(0.91400000000000003, 0.32900000000000001, 0.125, 0.40000000000000002)>, 'blend_mode': <0>}>}>]>}}
settings-version=10

[appfolder]
blur=false
blur-behind-folders=true
pipeline='pipeline_default'
pipeline-auto-mode=true
pipeline-dark='pipeline_classic_light_background'
pipeline-light='pipeline_default_light'
style-dialogs=1

[applications]
blur=true
dynamic-opacity=false
enable-all=false
opacity=170
pipeline='pipeline_default'
pipeline-auto-mode=false
pipeline-dark='pipeline_default'
pipeline-light='pipeline_default_light'
whitelist=['org.gnome.Ptyxis', 'Code']

[coverflow-alt-tab]
blur=false
pipeline='pipeline_classic_dark_background'
pipeline-auto-mode=false
pipeline-dark='pipeline_default'
pipeline-light='pipeline_default'

[dash-to-dock]
override-background=true
pipeline='pipeline_classic_light_background'
pipeline-auto-mode=false
pipeline-dark='pipeline_default_light'
pipeline-light='pipeline_classic_dark_background'
static-blur=true
style-dash-to-dock=0
unblur-in-overview=false

[dash-to-panel]
blur-original-panel=false

[hidetopbar]
compatibility=false

[lockscreen]
blur=true
pipeline='pipeline_default'
pipeline-dark='pipeline_default'
pipeline-light='pipeline_default_light'

[overview]
blur=true
pipeline='pipeline_default'
pipeline-auto-mode=false
pipeline-dark='pipeline_default'
pipeline-light='pipeline_default_light'
style-components=2

[panel]
blur=true
force-light-text=false
match-theme-in-overview=false
override-background=true
override-background-dynamically=true
override-background-dynamically-mode=0
pipeline='pipeline_default'
pipeline-auto-mode=true
pipeline-dark='pipeline_classic_light_background'
pipeline-light='pipeline_classic_light_background'
static-blur=true
style-panel=0
unblur-in-overview=true

[popup]
blur=true
blur-behind-dialogs=false
blur-calendar=true
blur-candidates=false
blur-dialogs=false
blur-keyboard=false
blur-menus=true
blur-notifications=true
blur-osds=false
blur-quick-settings=true
blur-resize-popups=false
blur-screenshot=true
blur-submenus=true
blur-switchers=false
override-background=true
pipeline='pipeline_default_light'
pipeline-auto-mode=false
pipeline-dark='pipeline_default_light'
pipeline-light='pipeline_default_light'
preserve-shell-theme=false
screenshot-corner-radius=36
static-blur=true
style-popup=3

[screenshot]
blur=false

[window-list]
blur=false
pipeline='pipeline_default'
pipeline-auto-mode=true
pipeline-dark='pipeline_default'
pipeline-light='pipeline_default_light'
DCONF_DUMP_END
dconf reset -f /org/gnome/shell/extensions/vitals/
dconf load /org/gnome/shell/extensions/vitals/ <<'DCONF_DUMP_END'
[/]
hot-sensors=['_processor_usage_', '_memory_usage_', '_gpu#1_utilization_', '_gpu#1_temperature_']
include-public-ip=false
position-in-panel=2
show-gpu=true
DCONF_DUMP_END
dconf write /org/gnome/desktop/screensaver/picture-uri "'file:///usr/share/backgrounds/endycal-Flying_Boxes_Light.png'"
dconf write /org/gnome/shell/enabled-extensions "['tiling-assistant@ubuntu.com', 'snapd-search-provider@canonical.com', 'web-search-provider@ubuntu.com', 'ubuntu-appindicators@ubuntu.com', 'weatherpanel@attentivecoder', 'ubuntu-dock@ubuntu.com', 'hide-battery-icon@nonetype', 'blur-my-shell@aunetx', 'Vitals@CoreCoding.com', 'popup-tint@nonetype']"
dconf write /org/gnome/shell/disabled-extensions "['dynamic-panel@velhlkj.com', 'apps-menu@gnome-shell-extensions.gcampax.github.com', 'appindicatorsupport@rgcjonas.gmail.com', 'burn-my-windows@schneegans.github.com', 'just-perfection-desktop@just-perfection', 'ding@rastersoft.com', 'wack-lockscreen-clock@rinzler69-wastaken.github.com', 'system-monitor@gnome-shell-extensions.gcampax.github.com']"
echo "Done. Log out and back in for every change to apply."
