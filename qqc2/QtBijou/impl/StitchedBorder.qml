import QtQuick

Canvas {
    id: stitched

    property real radius: 6
    property real inset: 3
    property color stitchColor: "#af798d"
    property color sparkleColor: "#f2a3b9"
    property bool cornerSparkles: false

    antialiasing: true
    onRadiusChanged: requestPaint()
    onInsetChanged: requestPaint()
    onStitchColorChanged: requestPaint()
    onSparkleColorChanged: requestPaint()
    onCornerSparklesChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d");
        ctx.reset();
        const x = inset + 0.5;
        const y = inset + 0.5;
        const w = width - inset * 2 - 1;
        const h = height - inset * 2 - 1;
        if (w < 8 || h < 8)
            return;

        const r = Math.max(1.5, Math.min(radius, w * 0.5, h * 0.5));
        ctx.save();
        ctx.strokeStyle = stitchColor;
        ctx.lineWidth = 0.9;
        ctx.setLineDash([3, 3]);
        ctx.beginPath();
        ctx.roundedRect(x, y, w, h, r, r);
        ctx.stroke();
        ctx.setLineDash([]);

        if (cornerSparkles && w >= 28 && h >= 22) {
            const ins = Math.min(4.5, Math.max(2.5, r * 0.45));
            const sr = 2.6;
            const k = sr * 0.2;
            const pts = [
                [x + ins, y + ins],
                [x + w - ins, y + ins],
                [x + ins, y + h - ins],
                [x + w - ins, y + h - ins]
            ];
            ctx.fillStyle = sparkleColor;
            for (let i = 0; i < pts.length; ++i) {
                const cx = pts[i][0];
                const cy = pts[i][1];
                ctx.beginPath();
                ctx.moveTo(cx, cy - sr);
                ctx.quadraticCurveTo(cx + k, cy - k, cx + sr, cy);
                ctx.quadraticCurveTo(cx + k, cy + k, cx, cy + sr);
                ctx.quadraticCurveTo(cx - k, cy + k, cx - sr, cy);
                ctx.quadraticCurveTo(cx - k, cy - k, cx, cy - sr);
                ctx.closePath();
                ctx.fill();
            }
        }
        ctx.restore();
    }
}
