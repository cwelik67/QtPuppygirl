// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.ProgressBar {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    contentItem: Item {
        implicitWidth: 140
        implicitHeight: 22
        scale: control.mirrored ? -1 : 1

        Rectangle {
            id: fillBar
            height: parent.height
            width: (control.indeterminate ? 1.0 : control.position) * parent.width
            visible: control.indeterminate || control.position > 0

            radius: Math.min(6, height * 0.5)
            gradient: Gradient {
                GradientStop {
                    position: 0.0
                    color: control.enabled ? Qt.lighter(QtBijou.rose(control.palette), 1.08)
                                           : QtBijou.disabledButtonColor(control.palette)
                }
                GradientStop {
                    position: 1.0
                    color: control.enabled ? Qt.darker(QtBijou.rose(control.palette), 1.08)
                                           : QtBijou.disabledButtonColor(control.palette)
                }
            }
            border.width: 1
            border.color: control.enabled ? QtBijou.roseDeep(control.palette)
                                          : QtBijou.disabledOutline(control.palette)
            clip: true

            // Crisp 45-degree diagonal satin ribbon stripes
            Canvas {
                id: stripes
                anchors.fill: parent
                anchors.margins: 1
                property real phase: 0
                property color stripeCol: Qt.alpha(QtBijou.pearl(control.palette), 0.28)
                onPhaseChanged: requestPaint()
                onStripeColChanged: requestPaint()
                onWidthChanged: requestPaint()
                onHeightChanged: requestPaint()

                NumberAnimation on phase {
                    running: control.indeterminate && control.visible
                    from: 0
                    to: 12
                    duration: 650
                    loops: Animation.Infinite
                }

                onPaint: {
                    const ctx = getContext("2d");
                    ctx.reset();
                    if (width < 4 || height < 3)
                        return;
                    const pitch = 12;
                    ctx.strokeStyle = stripeCol;
                    ctx.lineWidth = 4.2;
                    ctx.beginPath();
                    for (let x = -height - pitch + phase; x < width + height + pitch; x += pitch) {
                        ctx.moveTo(x, height + 2);
                        ctx.lineTo(x + height, -2);
                    }
                    ctx.stroke();
                }
            }

            // Plump pearl heart charm riding at the leading tip
            JiraiGlyph {
                kind: "heart"
                x: parent.width - width - 4
                y: (parent.height - height) * 0.5
                width: Math.min(9.5, parent.height * 0.52)
                height: width
                fillColor: QtBijou.pearl(control.palette)
                strokeColor: QtBijou.roseDeep(control.palette)
                accentColor: "transparent"
                visible: control.enabled && !control.indeterminate && parent.width >= 22
            }

            // Gently gliding hearts & sparkles along indeterminate ribbon
            Row {
                anchors.centerIn: parent
                spacing: 22
                visible: control.enabled && control.indeterminate && parent.width >= 50
                opacity: 0.72
                Repeater {
                    model: Math.max(1, Math.floor(fillBar.width / 32))
                    delegate: JiraiGlyph {
                        required property int index
                        kind: index % 2 === 0 ? "heart" : "sparkle"
                        width: 7
                        height: 7
                        fillColor: QtBijou.pearl(control.palette)
                        accentColor: "transparent"
                    }
                }
            }
        }
    }

    background: Rectangle {
        implicitWidth: 140
        implicitHeight: 22

        radius: Math.min(7, height * 0.5)
        color: control.enabled ? control.palette.base : control.palette.window
        border.width: 1
        border.color: control.enabled ? QtBijou.outline(control.palette)
                                      : QtBijou.disabledOutline(control.palette)

        StitchedBorder {
            anchors.fill: parent
            inset: 2.5
            radius: Math.max(1.5, parent.radius - 2)
            stitchColor: QtBijou.stitch(control.palette)
            visible: parent.height >= 12
        }

        // Subtle lace polka-dots inside the unfilled trough
        Canvas {
            anchors.fill: parent
            property color dotCol: Qt.alpha(QtBijou.lace(control.palette), 0.3)
            onDotColChanged: requestPaint()
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            onPaint: {
                const ctx = getContext("2d");
                ctx.reset();
                if (height < 10)
                    return;
                ctx.fillStyle = dotCol;
                const cy = height * 0.5;
                for (let x = 10; x < width - 8; x += 12) {
                    ctx.beginPath();
                    ctx.arc(x, cy, 1.0, 0, Math.PI * 2);
                    ctx.fill();
                }
            }
        }
    }
}
