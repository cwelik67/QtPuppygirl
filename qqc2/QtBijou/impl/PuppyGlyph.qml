import QtQuick

Canvas {
    id: glyph

    // Puppygirl glyphs, all drawn procedurally in code (no image assets):
    // "paw" | "ears" | "collar" | "bone" | "sparkle"
    // | "arrow" | "diamond" | "rosette"
    property string kind: "paw"
    property color fillColor: "#f2a3b9"
    property color strokeColor: "transparent"
    property color accentColor: "#fff7f9"
    property color knotColor: "#fff7f9"
    property bool vertical: false
    property real arrowRotation: 0
    property int petals: 8
    property real scallopDepth: 1.2

    antialiasing: true
    onKindChanged: requestPaint()
    onFillColorChanged: requestPaint()
    onStrokeColorChanged: requestPaint()
    onAccentColorChanged: requestPaint()
    onKnotColorChanged: requestPaint()
    onVerticalChanged: requestPaint()
    onArrowRotationChanged: requestPaint()
    onPetalsChanged: requestPaint()
    onScallopDepthChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d");
        ctx.reset();
        const w = width;
        const h = height;
        if (w < 2 || h < 2)
            return;

        const ellipse = function(cx, cy, rx, ry, rotation) {
            ctx.save();
            ctx.translate(cx, cy);
            ctx.rotate(rotation || 0);
            ctx.scale(1, ry / rx);
            ctx.beginPath();
            ctx.arc(0, 0, rx, 0, Math.PI * 2);
            ctx.restore();
        };

        if (kind === "paw") {
            // One big pad and four toe beans.
            const dim = Math.min(w, h);
            const ox = (w - dim) / 2;
            const oy = (h - dim) / 2;
            const toes = [
                [0.16, 0.38, 0.11, 0.16, -0.45],
                [0.38, 0.20, 0.12, 0.17, -0.15],
                [0.62, 0.20, 0.12, 0.17, 0.15],
                [0.84, 0.38, 0.11, 0.16, 0.45]
            ];
            ctx.fillStyle = fillColor;
            for (let i = 0; i < toes.length; ++i) {
                const t = toes[i];
                ellipse(ox + dim * t[0], oy + dim * t[1],
                        dim * t[2], dim * t[3], t[4]);
                ctx.fill();
                if (strokeColor.a > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = Math.max(0.6, dim * 0.045);
                    ctx.stroke();
                }
            }
            ellipse(ox + dim * 0.50, oy + dim * 0.68,
                    dim * 0.30, dim * 0.24, 0);
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.6, dim * 0.045);
                ctx.stroke();
            }
            if (accentColor.a > 0 && dim >= 9) {
                ctx.fillStyle = accentColor;
                ellipse(ox + dim * 0.39, oy + dim * 0.60,
                        dim * 0.085, dim * 0.055, -0.35);
                ctx.fill();
            }
        } else if (kind === "ears") {
            // Floppy puppy ears on a headband, meant to perch on top
            // of dials, group boxes and other round controls.
            const cx = w * 0.5;
            const bandY = h * 0.34;
            ctx.lineCap = "round";
            ctx.strokeStyle = fillColor;
            ctx.lineWidth = Math.max(1.4, h * 0.16);
            ctx.beginPath();
            ctx.arc(cx, bandY + h * 0.34, w * 0.34, Math.PI * 1.08, Math.PI * 1.92);
            ctx.stroke();

            const ear = function(side) {
                const ex = cx + side * w * 0.34;
                ctx.beginPath();
                ctx.moveTo(ex, bandY - h * 0.10);
                ctx.bezierCurveTo(ex + side * w * 0.20, bandY - h * 0.16,
                                  ex + side * w * 0.24, bandY + h * 0.34,
                                  ex + side * w * 0.10, bandY + h * 0.58);
                ctx.bezierCurveTo(ex + side * w * 0.02, bandY + h * 0.70,
                                  ex - side * w * 0.10, bandY + h * 0.62,
                                  ex - side * w * 0.11, bandY + h * 0.34);
                ctx.bezierCurveTo(ex - side * w * 0.12, bandY + h * 0.08,
                                  ex - side * w * 0.06, bandY - h * 0.04,
                                  ex, bandY - h * 0.10);
                ctx.closePath();
                ctx.fillStyle = fillColor;
                ctx.fill();
                if (strokeColor.a > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = Math.max(0.7, h * 0.07);
                    ctx.stroke();
                }
                if (accentColor.a > 0) {
                    ctx.beginPath();
                    ctx.moveTo(ex + side * w * 0.02, bandY + h * 0.02);
                    ctx.bezierCurveTo(ex + side * w * 0.13, bandY + h * 0.04,
                                      ex + side * w * 0.14, bandY + h * 0.34,
                                      ex + side * w * 0.06, bandY + h * 0.50);
                    ctx.bezierCurveTo(ex - side * w * 0.02, bandY + h * 0.42,
                                      ex - side * w * 0.04, bandY + h * 0.14,
                                      ex + side * w * 0.02, bandY + h * 0.02);
                    ctx.closePath();
                    ctx.fillStyle = accentColor;
                    ctx.fill();
                }
            };
            ear(-1);
            ear(1);
            // Little bell where the headband meets in the middle.
            ctx.beginPath();
            ctx.arc(cx, bandY - h * 0.20, Math.max(1.4, h * 0.14), 0, Math.PI * 2);
            ctx.fillStyle = knotColor;
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.6, h * 0.06);
                ctx.stroke();
            }
        } else if (kind === "collar") {
            // Collar band with studs and a bell. Used as the slider
            // handle, so it rotates for vertical sliders.
            ctx.save();
            ctx.translate(w * 0.5, h * 0.5);
            if (vertical)
                ctx.rotate(Math.PI * 0.5);
            const bw = (vertical ? h : w) * 0.96;
            const bh = (vertical ? w : h) * 0.42;
            const grad = ctx.createLinearGradient(0, -bh * 0.5, 0, bh * 0.5);
            grad.addColorStop(0.0, accentColor);
            grad.addColorStop(0.45, fillColor);
            grad.addColorStop(1.0, Qt.darker(fillColor, 1.22));
            ctx.beginPath();
            ctx.roundedRect(-bw * 0.5, -bh * 0.5, bw, bh, bh * 0.5, bh * 0.5);
            ctx.fillStyle = grad;
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.7, bh * 0.09);
                ctx.stroke();
            }
            ctx.fillStyle = knotColor;
            const studs = [-0.36, -0.18, 0.18, 0.36];
            for (let i = 0; i < studs.length; ++i) {
                ctx.beginPath();
                ctx.arc(bw * studs[i], 0, Math.max(0.8, bh * 0.11), 0, Math.PI * 2);
                ctx.fill();
            }
            // Bell hanging from the middle of the band.
            const bellR = Math.max(2.2, bh * 0.34);
            ctx.beginPath();
            ctx.arc(0, bh * 0.5 + bellR * 0.55, bellR, 0, Math.PI * 2);
            ctx.fillStyle = knotColor;
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.7, bh * 0.09);
                ctx.stroke();
            }
            ctx.strokeStyle = strokeColor.a > 0 ? strokeColor : Qt.darker(fillColor, 1.3);
            ctx.lineWidth = Math.max(0.7, bellR * 0.22);
            ctx.lineCap = "round";
            ctx.beginPath();
            ctx.moveTo(-bellR * 0.55, bh * 0.5 + bellR * 0.95);
            ctx.lineTo(bellR * 0.55, bh * 0.5 + bellR * 0.95);
            ctx.stroke();
            ctx.beginPath();
            ctx.arc(0, bh * 0.5 + bellR * 1.15, Math.max(0.6, bellR * 0.18),
                    0, Math.PI * 2);
            ctx.fillStyle = strokeColor.a > 0 ? strokeColor : Qt.darker(fillColor, 1.3);
            ctx.fill();
            ctx.restore();
        } else if (kind === "bone") {
            // Dog bone, slightly tilted, for separators and progress.
            ctx.save();
            ctx.translate(w * 0.5, h * 0.5);
            ctx.rotate(-0.28);
            const len = Math.min(w, h * 2.2) * 0.86;
            const thick = Math.min(h, w * 0.5) * 0.34;
            const knob = thick * 0.62;
            ctx.fillStyle = fillColor;
            ctx.beginPath();
            ctx.roundedRect(-len * 0.5, -thick * 0.5, len, thick,
                            thick * 0.5, thick * 0.5);
            ctx.fill();
            const knobs = [[-len * 0.5, -thick * 0.42], [-len * 0.5, thick * 0.42],
                           [len * 0.5, -thick * 0.42], [len * 0.5, thick * 0.42]];
            for (let i = 0; i < knobs.length; ++i) {
                ctx.beginPath();
                ctx.arc(knobs[i][0], knobs[i][1], knob, 0, Math.PI * 2);
                ctx.fill();
            }
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.6, thick * 0.14);
                for (let i = 0; i < knobs.length; ++i) {
                    ctx.beginPath();
                    ctx.arc(knobs[i][0], knobs[i][1], knob, 0, Math.PI * 2);
                    ctx.stroke();
                }
            }
            if (accentColor.a > 0 && len >= 12) {
                ctx.fillStyle = accentColor;
                ellipse(-len * 0.18, -thick * 0.16, len * 0.16, thick * 0.14, 0);
                ctx.fill();
            }
            ctx.restore();
        } else if (kind === "sparkle") {
            const r = Math.min(w, h) * 0.48;
            const cx = w * 0.5;
            const cy = h * 0.5;
            const k = r * 0.2;
            ctx.beginPath();
            ctx.moveTo(cx, cy - r);
            ctx.quadraticCurveTo(cx + k, cy - k, cx + r, cy);
            ctx.quadraticCurveTo(cx + k, cy + k, cx, cy + r);
            ctx.quadraticCurveTo(cx - k, cy + k, cx - r, cy);
            ctx.quadraticCurveTo(cx - k, cy - k, cx, cy - r);
            ctx.closePath();
            ctx.fillStyle = fillColor;
            ctx.fill();
            if (accentColor.a > 0 && r >= 3.2) {
                ctx.beginPath();
                ctx.arc(cx, cy, Math.max(0.9, r * 0.2), 0, Math.PI * 2);
                ctx.fillStyle = accentColor;
                ctx.fill();
            }
        } else if (kind === "diamond") {
            const rx = w * 0.46;
            const ry = h * 0.46;
            const cx = w * 0.5;
            const cy = h * 0.5;
            ctx.beginPath();
            ctx.moveTo(cx, cy - ry);
            ctx.lineTo(cx + rx, cy);
            ctx.lineTo(cx, cy + ry);
            ctx.lineTo(cx - rx, cy);
            ctx.closePath();
            ctx.fillStyle = fillColor;
            ctx.fill();
        } else if (kind === "arrow") {
            ctx.save();
            ctx.translate(w * 0.5, h * 0.5);
            ctx.rotate(arrowRotation * Math.PI / 180);
            const aw = Math.min(w, h) * 0.72;
            const ah = aw * 0.68;
            ctx.beginPath();
            ctx.moveTo(-aw * 0.5, -ah * 0.5);
            ctx.quadraticCurveTo(0, -ah * 0.22, aw * 0.5, -ah * 0.5);
            ctx.lineTo(0, ah * 0.5);
            ctx.closePath();
            ctx.fillStyle = fillColor;
            ctx.fill();
            ctx.restore();
        } else if (kind === "rosette") {
            const cx = w * 0.5;
            const cy = h * 0.5;
            const r = Math.min(w, h) * 0.5 - scallopDepth - 1.0;
            if (r < 2)
                return;
            ctx.beginPath();
            for (let i = 0; i < petals; ++i) {
                const a0 = (Math.PI * 2 * i) / petals;
                const a1 = (Math.PI * 2 * (i + 1)) / petals;
                const am = 0.5 * (a0 + a1);
                const x0 = cx + r * Math.cos(a0);
                const y0 = cy + r * Math.sin(a0);
                const xm = cx + (r + scallopDepth) * Math.cos(am);
                const ym = cy + (r + scallopDepth) * Math.sin(am);
                const x1 = cx + r * Math.cos(a1);
                const y1 = cy + r * Math.sin(a1);
                if (i === 0)
                    ctx.moveTo(x0, y0);
                ctx.quadraticCurveTo(xm, ym, x1, y1);
            }
            ctx.closePath();
            if (fillColor.a > 0) {
                ctx.fillStyle = fillColor;
                ctx.fill();
            }
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = 1.0;
                ctx.stroke();
            }
            if (accentColor.a > 0 && r > 3.5) {
                ctx.beginPath();
                ctx.arc(cx, cy, r - 1.1, 0, Math.PI * 2);
                ctx.strokeStyle = accentColor;
                ctx.lineWidth = 0.75;
                ctx.stroke();
            }
        }
    }
}
