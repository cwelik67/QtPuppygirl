import QtQuick

Canvas {
    id: trim

    property color laceColor: "#af798d"
    property color stitchColor: "#6e4e5c"
    property bool topEdge: false

    implicitHeight: 5
    antialiasing: true

    onLaceColorChanged: requestPaint()
    onStitchColorChanged: requestPaint()
    onTopEdgeChanged: requestPaint()
    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()

    onPaint: {
        const ctx = getContext("2d");
        ctx.reset();
        const w = width;
        const h = height;
        if (w < 8 || h < 4)
            return;

        const step = 10;
        const arch = 3.2;
        const yBase = topEdge ? 0.5 : (h - 0.5);
        const dir = topEdge ? 1 : -1;

        ctx.save();
        ctx.strokeStyle = stitchColor;
        ctx.lineWidth = 1;
        ctx.setLineDash([2, 3]);
        ctx.beginPath();
        ctx.moveTo(0, yBase + dir * (arch + 0.8));
        ctx.lineTo(w, yBase + dir * (arch + 0.8));
        ctx.stroke();
        ctx.setLineDash([]);

        ctx.strokeStyle = laceColor;
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.moveTo(0, yBase);
        for (let x = 0; x < w + step; x += step) {
            ctx.quadraticCurveTo(x + step * 0.5, yBase + dir * arch * 1.45,
                                 x + step, yBase);
        }
        ctx.stroke();

        ctx.fillStyle = laceColor;
        for (let x = 0; x < w + step; x += step) {
            ctx.beginPath();
            ctx.arc(x + step * 0.5, yBase + dir * arch * 0.42, 0.85, 0, Math.PI * 2);
            ctx.fill();
        }
        ctx.restore();
    }
}
