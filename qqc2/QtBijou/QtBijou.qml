pragma Singleton

import QtQuick

QtObject {
    function highlight(palette) {
        return palette ? palette.highlight : "transparent";
    }

    function highlightedText(palette) {
        return palette ? palette.highlightedText : "transparent";
    }

    function luminance(color) {
        const c = Qt.color(color);
        return 0.2126 * c.r + 0.7152 * c.g + 0.0722 * c.b;
    }

    function isLightPalette(palette) {
        if (!palette)
            return true;
        return luminance(palette.windowText) < luminance(palette.window);
    }

    function activePalette(palette) {
        return palette && palette.active ? palette.active : palette;
    }

    function mergedColors(colorA, colorB, factor) {
        const a = Qt.color(colorA);
        const b = Qt.color(colorB);
        return Qt.rgba((a.r * factor + b.r * (100 - factor)) / 100,
                       (a.g * factor + b.g * (100 - factor)) / 100,
                       (a.b * factor + b.b * (100 - factor)) / 100,
                       (a.a * factor + b.a * (100 - factor)) / 100);
    }

    // Signature rose accent from linkVisited when chromatic,
    // falling back to highlight on generic palettes.
    function rose(palette) {
        if (!palette)
            return "transparent";
        const lv = Qt.color(palette.linkVisited);
        const win = Qt.color(palette.window);
        if (lv.a > 0 && lv.hslSaturation > 0.14
                && Math.abs(luminance(lv) - luminance(win)) > 0.06)
            return lv;
        return palette.highlight;
    }

    function roseSoft(palette) {
        if (!palette)
            return "transparent";
        return mergedColors(rose(palette), palette.button, 26);
    }

    function roseDeep(palette) {
        if (!palette)
            return "transparent";
        return Qt.darker(rose(palette), isLightPalette(palette) ? 1.28 : 1.38);
    }

    // Puppygirl palette aliases. The style still follows the active
    // QPalette, these just name the roles the puppy motifs use.
    function pawPink(palette) {
        return rose(palette);
    }

    function collar(palette) {
        return roseDeep(palette);
    }

    function cream(palette) {
        return pearl(palette);
    }

    function cocoa(palette) {
        if (!palette)
            return "transparent";
        return mergedColors("#8a5a44", palette.windowText,
                            isLightPalette(palette) ? 72 : 45);
    }

    function bell(palette) {
        if (!palette)
            return "transparent";
        return mergedColors("#f6c453", rose(palette), 82);
    }

    // Lace tone from midlight with guaranteed contrast.
    function lace(palette) {
        if (!palette)
            return "transparent";
        const win = Qt.color(palette.window);
        const mid = Qt.color(palette.midlight);
        const r = rose(palette);
        if (mid.a > 0 && Math.abs(luminance(mid) - luminance(win)) > 0.05)
            return mergedColors(mid, r, 86);
        const base = isLightPalette(palette)
                     ? Qt.darker(win, 1.32)
                     : mergedColors(win, palette.windowText, 68);
        return mergedColors(base, r, 72);
    }

    function stitch(palette) {
        if (!palette)
            return "transparent";
        return mergedColors(lace(palette), palette.window, 56);
    }

    function pearl(palette) {
        if (!palette)
            return "transparent";
        return isLightPalette(palette)
               ? mergedColors("#fff9fb", palette.button, 62)
               : mergedColors(Qt.lighter(palette.button, 1.38), rose(palette), 68);
    }

    function cardColor(palette) {
        if (!palette)
            return "transparent";
        return mergedColors(palette.base, palette.window, 35);
    }

    function disabledText(palette) {
        const active = activePalette(palette);
        return active ? mergedColors(active.windowText, palette.window, 50)
                      : "transparent";
    }

    function disabledOutline(palette) {
        const active = activePalette(palette);
        return active ? mergedColors(lace(active), palette.window, 36)
                      : "transparent";
    }

    function disabledButtonColor(palette) {
        const active = activePalette(palette);
        return active ? mergedColors(active.button, palette.window, 55)
                      : "transparent";
    }

    function outline(palette) {
        if (!palette)
            return "transparent";
        return isLightPalette(palette)
                ? mergedColors(Qt.darker(palette.window, 1.3), lace(palette), 52)
                : mergedColors(mergedColors(palette.window, palette.windowText, 76),
                               lace(palette), 45);
    }

    function highlightedOutline(palette) {
        if (!palette)
            return "transparent";
        return rose(palette);
    }

    function tabFrameColor(palette) {
        if (!palette)
            return "transparent";
        return isLightPalette(palette)
               ? mergedColors(palette.base, palette.window, 55)
               : mergedColors(palette.window, palette.button, 68);
    }

    function buttonColor(palette, highlighted, down, hovered) {
        if (!palette)
            return "transparent";
        let color = palette.button;
        if (highlighted)
            color = mergedColors(rose(palette), color, 26);
        if (hovered && !down)
            color = mergedColors(rose(palette),
                                 Qt.lighter(color, isLightPalette(palette) ? 1.03 : 1.12),
                                 20);
        if (down)
            color = mergedColors(rose(palette), Qt.darker(color, 1.12), 16);
        return color;
    }

    function buttonOutline(palette, highlighted, enabled, hovered) {
        if (!palette)
            return "transparent";
        if (!enabled)
            return disabledOutline(palette);
        if (highlighted)
            return rose(palette);
        if (hovered)
            return lace(palette);
        return outline(palette);
    }

    function grooveColor(palette) {
        if (!palette)
            return "transparent";
        return isLightPalette(palette)
               ? Qt.darker(palette.window, 1.08)
               : Qt.darker(palette.base, 1.12);
    }
}
