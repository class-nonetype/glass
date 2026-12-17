// The look lives in stylesheet.css; GNOME Shell loads it just before calling enable().
import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';

export default class PopupTintExtension extends Extension {
    enable() {
        // The volume/brightness OSD exists before this stylesheet loads, so Blur my Shell has
        // already copied the theme's gray background onto it. Ask it to read it again.
        // This uses Blur my Shell internals (v78); if they change, nothing happens.
        try {
            Main.extensionManager.lookup('blur-my-shell@aunetx')
                ?.stateObj?._popup?.unblurred_surfaces?.update();
        } catch (e) {
            console.warn(`Popup Tint: could not refresh Blur my Shell popups: ${e.message}`);
        }
    }

    disable() {}
}
