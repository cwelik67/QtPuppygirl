import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.Dial {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    background: Canvas {
        id: dialFace
        implicitWidth: 78
        implicitHeight: 78

        readonly property color roseCol: control.enabled ? QtBijou.rose(control.palette)
                                                         : QtBijou.disabledOutline(control.palette)
        readonly property color laceCol: control.enabled ? QtBijou.lace(control.palette)
                                                         : QtBijou.disabledOutline(control.palette)
        readonly property color stitchCol: QtBijou.stitch(control.palette)
        readonly property color btnCol: control.enabled ? control.palette.button
                                                        : control.palette.window
        readonly property color pearlCol: QtBijou.pearl(control.palette)
        readonly property real curAngle: control.angle
        readonly property bool focused: control.visualFocus || control.pressed

        onRoseColChanged: requestPaint()
        onLaceColChanged: requestPaint()
        onStitchColChanged: requestPaint()
        onBtnColChanged: requestPaint()
        onPearlColChanged: requestPaint()
        onCurAngleChanged: requestPaint()
        onFocusedChanged: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()

        onPaint: {
            const ctx = getContext("2d");
            ctx.reset();
            const w = width;
            const h = height;
            const r = Math.min(w, h) * 0.5 - 2;
            if (r < 8)
                return;
            const cx = w * 0.5;
            const cy = h * 0.5;

            // 16-petal scalloped lace pocket-watch bezel
            const bezelR = r * 0.84;
            const petals = 16;
            const scallopDepth = Math.min(2.4, r * 0.08);
            ctx.beginPath();
            for (let i = 0; i < petals; ++i) {
                const a0 = (Math.PI * 2 * i) / petals;
                const a1 = (Math.PI * 2 * (i + 1)) / petals;
                const am = 0.5 * (a0 + a1);
                const x0 = cx + bezelR * Math.cos(a0);
                const y0 = cy + bezelR * Math.sin(a0);
                const xm = cx + (bezelR + scallopDepth) * Math.cos(am);
                const ym = cy + (bezelR + scallopDepth) * Math.sin(am);
                const x1 = cx + bezelR * Math.cos(a1);
                const y1 = cy + bezelR * Math.sin(a1);
                if (i === 0)
                    ctx.moveTo(x0, y0);
                ctx.quadraticCurveTo(xm, ym, x1, y1);
            }
            ctx.closePath();

            const grad = ctx.createLinearGradient(cx, cy - bezelR, cx, cy + bezelR);
            grad.addColorStop(0.0, Qt.lighter(btnCol, 1.09));
            grad.addColorStop(1.0, Qt.darker(btnCol, 1.1));
            ctx.fillStyle = grad;
            ctx.fill();
            ctx.strokeStyle = focused ? roseCol : laceCol;
            ctx.lineWidth = focused ? 1.3 : 1.05;
            ctx.stroke();

            // Inner dashed watch stitch ring
            const innerR = bezelR - Math.max(3.2, r * 0.15);
            ctx.save();
            ctx.strokeStyle = stitchCol;
            ctx.lineWidth = 0.95;
            ctx.setLineDash([2.5, 2.5]);
            ctx.beginPath();
            ctx.arc(cx, cy, innerR, 0, Math.PI * 2);
            ctx.stroke();
            ctx.restore();

            // 4 miniature compass diamonds at 12, 3, 6, 9
            if (innerR >= 12) {
                const cr = innerR - 3.5;
                ctx.fillStyle = QtBijou.mergedColors(roseCol, laceCol, 50);
                for (let i = 0; i < 4; ++i) {
                    const a = i * Math.PI * 0.5;
                    const dx = cx + cr * Math.cos(a);
                    const dy = cy + cr * Math.sin(a);
                    ctx.beginPath();
                    ctx.moveTo(dx, dy - 1.6);
                    ctx.lineTo(dx + 1.6, dy);
                    ctx.lineTo(dx, dy + 1.6);
                    ctx.lineTo(dx - 1.6, dy);
                    ctx.closePath();
                    ctx.fill();
                }
            }

            // 11 pearl dot ticks around the outer perimeter
            const startRad = (control.startAngle - 90) * Math.PI / 180;
            const endRad = (control.endAngle - 90) * Math.PI / 180;
            const count = 11;
            const dotR = Math.max(1.0, Math.min(1.8, r * 0.042));
            ctx.fillStyle = laceCol;
            for (let i = 0; i < count; ++i) {
                const t = i / (count - 1);
                const a = startRad + (endRad - startRad) * t;
                ctx.beginPath();
                ctx.arc(cx + (r - dotR) * Math.cos(a),
                        cy + (r - dotR) * Math.sin(a), dotR, 0, Math.PI * 2);
                ctx.fill();
            }

            // Active rose sweep arc
            const curRad = (curAngle - 90) * Math.PI / 180;
            if (Math.abs(curRad - startRad) > 0.01) {
                ctx.beginPath();
                ctx.arc(cx, cy, bezelR - 1.6, startRad, curRad, curRad < startRad);
                ctx.strokeStyle = roseCol;
                ctx.lineWidth = Math.max(1.8, Math.min(2.6, r * 0.07));
                ctx.lineCap = "round";
                ctx.stroke();
            }
        }
        // Miniature pocket-watch ribbon bow crown at 12 o'clock
        JiraiGlyph {
            kind: "bow"
            withTails: false
            anchors.horizontalCenter: parent.horizontalCenter
            y: 1
            width: 15
            height: 9
            fillColor: dialFace.roseCol
            accentColor: dialFace.pearlCol
            knotColor: dialFace.pearlCol
            strokeColor: QtBijou.roseDeep(control.palette)
            visible: parent.width >= 44
        }
    }

    handle: Item {
        id: needleGroup
        anchors.centerIn: parent
        width: Math.min(control.availableWidth, control.availableHeight)
        height: width
        rotation: control.angle

        readonly property real r: Math.min(width, height) * 0.5 - 2
        readonly property real len: Math.max(8, r * 0.62)

        // Slender gothic pointer needle
        Rectangle {
            x: (parent.width - width) * 0.5
            y: parent.height * 0.5 - needleGroup.len
            width: 2.2
            height: needleGroup.len
            radius: 1.1
            color: control.enabled ? QtBijou.rose(control.palette)
                                   : QtBijou.disabledText(control.palette)
        }

        // Tip jewel pip
        Rectangle {
            width: 6
            height: 6
            radius: 3
            x: (parent.width - width) * 0.5
            y: parent.height * 0.5 - needleGroup.len - 2.5
            color: control.enabled ? QtBijou.rose(control.palette)
                                   : QtBijou.disabledText(control.palette)
            border.width: 0.9
            border.color: QtBijou.roseDeep(control.palette)
        }

        // Pearl center hub
        Rectangle {
            anchors.centerIn: parent
            width: 8
            height: 8
            radius: 4
            color: QtBijou.pearl(control.palette)
            border.width: 1.1
            border.color: control.enabled ? QtBijou.rose(control.palette)
                                          : QtBijou.disabledOutline(control.palette)
        }
    }
}
