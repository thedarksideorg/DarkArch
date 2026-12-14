pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string idName: "tokyo-night"
    property string name: "Tokyo Night"
    property string mode: "dark"
    property string barStyle: "pills"
    property string uiFont: "Ubuntu Sans"
    property int uiFontSize: 11
    property string monoFont: "UbuntuSansMono Nerd Font"

    property color bg: "#1a1b26"
    property color bgDark: "#16161e"
    property color bgAlt: "#24283b"
    property color surface: "#292e42"
    property color border: "#414868"
    property color fg: "#c0caf5"
    property color fgMuted: "#565f89"
    property color accent: "#7aa2f7"
    property color accentAlt: "#bb9af7"
    property color onAccent: "#15161e"
    property color cyan: "#7dcfff"
    property color green: "#9ece6a"
    property color yellow: "#e0af68"
    property color orange: "#ff9e64"
    property color red: "#f7768e"
    property color magenta: "#bb9af7"

    readonly property bool isPills: (ShellState.barStyleOverride !== "" ? ShellState.barStyleOverride : barStyle) === "pills"
    readonly property int barHeight: isPills ? 36 : 34

    function alpha(c, a) {
        return Qt.alpha(c, a);
    }

    function parseTheme(raw) {
        if (!raw || raw.trim() === "") return;
        try {
            const d = JSON.parse(raw);
            if (d.id) idName = d.id;
            if (d.name) name = d.name;
            if (d.mode) mode = d.mode;
            barStyle = d.barStyle ? d.barStyle : "pills";
            if (d.uiFont) uiFont = d.uiFont;
            if (d.uiFontSize) uiFontSize = d.uiFontSize;
            if (d.monoFont) monoFont = d.monoFont;

            if (d.colors) {
                const c = d.colors;
                if (c.bg) bg = c.bg;
                if (c.bgDark) bgDark = c.bgDark;
                if (c.bgAlt) bgAlt = c.bgAlt;
                if (c.surface) surface = c.surface;
                if (c.border) border = c.border;
                if (c.fg) fg = c.fg;
                if (c.fgMuted) fgMuted = c.fgMuted;
                if (c.accent) accent = c.accent;
                if (c.accentAlt) accentAlt = c.accentAlt;
                if (c.onAccent) onAccent = c.onAccent;
                if (c.cyan) cyan = c.cyan;
                if (c.green) green = c.green;
                if (c.yellow) yellow = c.yellow;
                if (c.orange) orange = c.orange;
                if (c.red) red = c.red;
                if (c.magenta) magenta = c.magenta;
            }
            // Clear manual override when a new theme is applied so the theme's barStyle wins
            ShellState.barStyleOverride = "";
        } catch (e) {
            console.warn("DarkArch Theme parse warning:", e);
        }
    }

    Timer {
        id: reloadDebounce
        interval: 80
        repeat: false
        onTriggered: themeFile.reload()
    }

    FileView {
        id: themeFile
        path: Quickshell.env("HOME") + "/.config/DarkArch/theme.json"
        blockLoading: true
        watchChanges: true
        onFileChanged: reloadDebounce.restart()
        onLoaded: root.parseTheme(text())
    }

    Component.onCompleted: parseTheme(themeFile.text())
}
