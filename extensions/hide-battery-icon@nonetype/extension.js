import GLib from 'gi://GLib';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';
import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';

export default class HideBatteryIconExtension extends Extension {
    enable() {
        // The system indicator is created asynchronously; wait until it exists.
        this._sourceId = GLib.timeout_add(GLib.PRIORITY_DEFAULT, 200, () => {
            const system = Main.panel.statusArea.quickSettings?._system;
            if (!system)
                return GLib.SOURCE_CONTINUE;
            this._indicator = system._indicator;
            this._indicator.hide();
            this._sourceId = 0;
            return GLib.SOURCE_REMOVE;
        });
    }

    disable() {
        if (this._sourceId) {
            GLib.source_remove(this._sourceId);
            this._sourceId = 0;
        }
        this._indicator?.show();
        this._indicator = null;
    }
}
