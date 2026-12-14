pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
    id: root

    property bool dnd: false
    property bool use24h: false
    property string barStyleOverride: ""

    function toggleBarStyle() {
        const current = (barStyleOverride !== "" ? barStyleOverride : Theme.barStyle);
        barStyleOverride = (current === "pills") ? "full" : "pills";
    }

    function openFloatingTui(cmd, w, h) {
        const width = w || 1050;
        const height = h || 660;
        Hyprland.dispatch(
            'hl.dsp.exec_cmd("kitty -e ' + cmd + '", { float = true, size = { ' + width + ', ' + height + ' }, center = true })'
        );
    }

    function openThemePicker() {
        Quickshell.execDetached([Quickshell.env("HOME") + "/.config/DarkArch/bin/darkarch-theme-picker"]);
    }
}
