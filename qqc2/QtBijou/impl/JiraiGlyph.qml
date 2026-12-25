import QtQuick

Canvas {
    id: glyph

    // "heart" | "sparkle" | "bow" | "arrow" | "diamond" | "rosette"
    property string kind: "heart"
    property color fillColor: "#f2a3b9"
    property color strokeColor: "transparent"
    property color accentColor: "#fff7f9"
    property color knotColor: "#fff7f9"
    property bool vertical: false
    property bool withTails: true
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
    onWithTailsChanged: requestPaint()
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

        if (kind === "heart") {
            const dim = Math.min(w, h);
            const ox = (w - dim) / 2;
            const oy = (h - dim) / 2;
            ctx.beginPath();
            ctx.moveTo(ox + dim * 0.50, oy + dim * 0.28);
            ctx.bezierCurveTo(ox + dim * 0.44, oy + dim * 0.04,
                              ox + dim * 0.04, oy + dim * 0.06,
                              ox + dim * 0.04, oy + dim * 0.36);
            ctx.bezierCurveTo(ox + dim * 0.04, oy + dim * 0.64,
                              ox + dim * 0.34, oy + dim * 0.82,
                              ox + dim * 0.50, oy + dim * 0.96);
            ctx.bezierCurveTo(ox + dim * 0.66, oy + dim * 0.82,
                              ox + dim * 0.96, oy + dim * 0.64,
                              ox + dim * 0.96, oy + dim * 0.36);
            ctx.bezierCurveTo(ox + dim * 0.96, oy + dim * 0.06,
                              ox + dim * 0.56, oy + dim * 0.04,
                              ox + dim * 0.50, oy + dim * 0.28);
            ctx.closePath();
            ctx.fillStyle = fillColor;
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = Math.max(0.7, Math.min(1.1, dim * 0.07));
                ctx.stroke();
            }
            if (accentColor.a > 0 && dim >= 6.5) {
                ctx.save();
                ctx.translate(ox + dim * 0.28, oy + dim * 0.30);
                ctx.scale(1.15, 0.85);
                ctx.beginPath();
                ctx.arc(0, 0, dim * 0.085, 0, Math.PI * 2);
                ctx.fillStyle = accentColor;
                ctx.fill();
                ctx.restore();
            }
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
        } else if (kind === "bow") {
            ctx.save();
            ctx.translate(w * 0.5, h * 0.5);
            if (vertical)
                ctx.rotate(Math.PI * 0.5);
            const sx = (vertical ? h : w) * 0.46;
            const sy = (vertical ? w : h) * 0.44;

            if (withTails) {
                ctx.beginPath();
                ctx.moveTo(-0.14 * sx, 0.14 * sy);
                ctx.quadraticCurveTo(-0.42 * sx, 0.56 * sy, -0.66 * sx, 0.94 * sy);
                ctx.lineTo(-0.36 * sx, 0.80 * sy);
                ctx.lineTo(-0.22 * sx, 0.98 * sy);
                ctx.quadraticCurveTo(-0.08 * sx, 0.52 * sy, -0.02 * sx, 0.18 * sy);
                ctx.closePath();

                ctx.moveTo(0.14 * sx, 0.14 * sy);
                ctx.quadraticCurveTo(0.42 * sx, 0.56 * sy, 0.66 * sx, 0.94 * sy);
                ctx.lineTo(0.36 * sx, 0.80 * sy);
                ctx.lineTo(0.22 * sx, 0.98 * sy);
                ctx.quadraticCurveTo(0.08 * sx, 0.52 * sy, 0.02 * sx, 0.18 * sy);
                ctx.closePath();

                ctx.fillStyle = Qt.darker(fillColor, 1.16);
                ctx.fill();
                if (strokeColor.a > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = 0.9;
                    ctx.stroke();
                }
            }

            const grad = ctx.createLinearGradient(0, -sy * 0.85, 0, sy * 0.75);
            grad.addColorStop(0.0, accentColor);
            grad.addColorStop(0.45, fillColor);
            grad.addColorStop(1.0, Qt.darker(fillColor, 1.18));

            ctx.beginPath();
            ctx.moveTo(-0.10 * sx, -0.12 * sy);
            ctx.bezierCurveTo(-0.46 * sx, -0.96 * sy, -1.02 * sx, -0.78 * sy, -0.98 * sx, 0.02 * sy);
            ctx.bezierCurveTo(-0.96 * sx, 0.72 * sy, -0.44 * sx, 0.66 * sy, -0.10 * sx, 0.16 * sy);
            ctx.closePath();

            ctx.moveTo(0.10 * sx, -0.12 * sy);
            ctx.bezierCurveTo(0.46 * sx, -0.96 * sy, 1.02 * sx, -0.78 * sy, 0.98 * sx, 0.02 * sy);
            ctx.bezierCurveTo(0.96 * sx, 0.72 * sy, 0.44 * sx, 0.66 * sy, 0.10 * sx, 0.16 * sy);
            ctx.closePath();

            ctx.fillStyle = grad;
            ctx.fill();
            if (strokeColor.a > 0) {
                ctx.strokeStyle = strokeColor;
                ctx.lineWidth = 0.95;
                ctx.lineJoin = "round";
                ctx.stroke();

                ctx.beginPath();
                ctx.moveTo(-0.18 * sx, 0.02 * sy);
                ctx.lineTo(-0.56 * sx, -0.04 * sy);
                ctx.moveTo(0.18 * sx, 0.02 * sy);
                ctx.lineTo(0.56 * sx, -0.04 * sy);
                ctx.lineWidth = 0.75;
                ctx.stroke();
            }

            if (sx >= 7.0 && sy >= 5.5) {
                const hw = sx * 0.62;
                const hh = sy * 0.68;
                const hx = -hw * 0.5;
                const hy = -hh * 0.5;
                ctx.beginPath();
                ctx.moveTo(hx + hw * 0.50, hy + hh * 0.28);
                ctx.bezierCurveTo(hx + hw * 0.44, hy + hh * 0.04,
                                  hx + hw * 0.04, hy + hh * 0.06,
                                  hx + hw * 0.04, hy + hh * 0.36);
                ctx.bezierCurveTo(hx + hw * 0.04, hy + hh * 0.64,
                                  hx + hw * 0.34, hy + hh * 0.82,
                                  hx + hw * 0.50, hy + hh * 0.96);
                ctx.bezierCurveTo(hx + hw * 0.66, hy + hh * 0.82,
                                  hx + hw * 0.96, hy + hh * 0.64,
                                  hx + hw * 0.96, hy + hh * 0.36);
                ctx.bezierCurveTo(hx + hw * 0.96, hy + hh * 0.06,
                                  hx + hw * 0.56, hy + hh * 0.04,
                                  hx + hw * 0.50, hy + hh * 0.28);
                ctx.closePath();
                ctx.fillStyle = knotColor;
                ctx.fill();
                if (strokeColor.a > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = 0.85;
                    ctx.stroke();
                }
                if (accentColor.a > 0) {
                    ctx.beginPath();
                    ctx.arc(hx + hw * 0.30, hy + hh * 0.32, Math.max(0.7, hw * 0.085), 0, Math.PI * 2);
                    ctx.fillStyle = accentColor;
                    ctx.fill();
                }
            } else {
                const kw = sx * 0.44;
                const kh = sy * 0.68;
                ctx.beginPath();
                ctx.roundedRect(-kw * 0.5, -kh * 0.5, kw, kh, sx * 0.16, sx * 0.16);
                ctx.fillStyle = knotColor;
                ctx.fill();
                if (strokeColor.a > 0) {
                    ctx.strokeStyle = strokeColor;
                    ctx.lineWidth = 0.9;
                    ctx.stroke();
                }
                if (accentColor.a > 0) {
                    ctx.beginPath();
                    ctx.arc(-sx * 0.01, -sy * 0.12, Math.max(0.8, sx * 0.08), 0, Math.PI * 2);
                    ctx.fillStyle = accentColor;
                    ctx.fill();
                }
            }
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
