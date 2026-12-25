import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.BusyIndicator {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 4

    contentItem: Item {
        id: spinner
        implicitWidth: 40
        implicitHeight: 40
        visible: control.running

        // Delicate stitched halo ring
        Canvas {
            anchors.fill: parent
            property color stitchCol: QtBijou.stitch(control.palette)
            onStitchColChanged: requestPaint()
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            onPaint: {
                const ctx = getContext("2d");
                ctx.reset();
                const r = Math.min(width, height) * 0.36;
                if (r < 4)
                    return;
                ctx.strokeStyle = stitchCol;
                ctx.lineWidth = 0.9;
                ctx.setLineDash([2.5, 2.5]);
                ctx.beginPath();
                ctx.arc(width * 0.5, height * 0.5, r, 0, Math.PI * 2);
                ctx.stroke();
            }
        }

        // Gently pulsing heartbeat center charm
        JiraiGlyph {
            id: centerHeart
            kind: "heart"
            anchors.centerIn: parent
            width: 10
            height: 10
            fillColor: QtBijou.rose(control.palette)
            strokeColor: QtBijou.roseDeep(control.palette)
            accentColor: QtBijou.pearl(control.palette)

            SequentialAnimation on scale {
                running: control.running && control.visible
                loops: Animation.Infinite
                NumberAnimation { from: 0.85; to: 1.15; duration: 480; easing.type: Easing.InOutSine }
                NumberAnimation { from: 1.15; to: 0.85; duration: 480; easing.type: Easing.InOutSine }
            }
        }

        // Orbiting constellation of alternating hearts and 4-point sparkles
        Item {
            id: orbit
            anchors.fill: parent

            RotationAnimator {
                target: orbit
                from: 0
                to: 360
                duration: 2800
                loops: Animation.Infinite
                running: control.running && control.visible
            }

            Repeater {
                model: 8

                delegate: JiraiGlyph {
                    required property int index

                    readonly property real orbAngle: (index / 8) * Math.PI * 2 - Math.PI * 0.5
                    readonly property real orbitR: Math.min(orbit.width, orbit.height) * 0.36
                    readonly property bool isHeart: index % 2 === 0

                    kind: isHeart ? "heart" : "sparkle"
                    width: isHeart ? 8 : 7
                    height: isHeart ? 8 : 7
                    x: orbit.width * 0.5 + Math.cos(orbAngle) * orbitR - width * 0.5
                    y: orbit.height * 0.5 + Math.sin(orbAngle) * orbitR - height * 0.5
                    rotation: -orbit.rotation
                    fillColor: isHeart ? QtBijou.rose(control.palette)
                                       : QtBijou.lace(control.palette)
                    accentColor: QtBijou.pearl(control.palette)
                    opacity: 0.35 + 0.65 * ((index + 1) / 8)
                    scale: 0.78 + 0.28 * ((index + 1) / 8)
                }
            }
        }
    }
}
