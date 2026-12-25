// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou

Rectangle {
    id: indicator

    property T.AbstractButton control

    implicitWidth: 46
    implicitHeight: 20

    radius: height / 2
    color: control.enabled ? QtBijou.grooveColor(control.palette)
                           : QtBijou.disabledButtonColor(control.palette)
    border.width: 1
    border.color: !control.enabled ? QtBijou.disabledOutline(control.palette)
                : (control.visualFocus || control.checked) ? QtBijou.rose(control.palette)
                : control.hovered ? QtBijou.lace(control.palette)
                                  : QtBijou.outline(control.palette)
    Behavior on border.color { ColorAnimation { duration: 140 } }

    // Miniature criss-cross corset X-lacing on the unfilled velvet side
    Canvas {
        anchors.verticalCenter: parent.verticalCenter
        x: indicator.control.checked ? 6 : parent.width - width - 6
        width: 20
        height: 10
        opacity: indicator.control.enabled ? 0.72 : 0.3
        property color laceCol: QtBijou.lace(indicator.control.palette)
        property color pearlCol: QtBijou.pearl(indicator.control.palette)
        onLaceColChanged: requestPaint()
        onPearlColChanged: requestPaint()
        onPaint: {
            const ctx = getContext("2d");
            ctx.reset();
            ctx.strokeStyle = laceCol;
            ctx.lineWidth = 1.05;
            ctx.lineCap = "round";
            const xs = [2, 8.5, 15];
            ctx.beginPath();
            for (let i = 0; i < xs.length; ++i) {
                ctx.moveTo(xs[i], 2);
                ctx.lineTo(xs[i] + 3.5, 8);
                ctx.moveTo(xs[i] + 3.5, 2);
                ctx.lineTo(xs[i], 8);
            }
            ctx.stroke();
            ctx.fillStyle = pearlCol;
            for (let i = 0; i < xs.length; ++i) {
                ctx.beginPath();
                ctx.arc(xs[i] + 1.75, 5, 0.75, 0, Math.PI * 2);
                ctx.fill();
            }
        }
    }

    // Active satin rose ribbon fill
    Rectangle {
        x: indicator.control.mirrored ? handle.x : 0
        width: indicator.control.mirrored ? parent.width - handle.x : handle.x + handle.width
        height: parent.height

        radius: height / 2
        gradient: Gradient {
            GradientStop { position: 0.0; color: Qt.lighter(QtBijou.rose(indicator.control.palette), 1.08) }
            GradientStop { position: 1.0; color: Qt.darker(QtBijou.rose(indicator.control.palette), 1.08) }
        }
        border.width: indicator.control.enabled ? 1 : 0
        border.color: QtBijou.roseDeep(indicator.control.palette)
        opacity: indicator.control.checked ? 1.0 : 0.0
        Behavior on opacity { NumberAnimation { duration: 140 } }

        // Delicate stitched ribbon highlight inside active track
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            x: 6
            width: Math.max(0, parent.width - 26)
            height: 2
            radius: 1
            color: Qt.alpha(QtBijou.pearl(indicator.control.palette), 0.4)
            visible: indicator.control.checked && width > 4
        }
    }

    // Pearl cameo sliding knob with embossed mini heart
    Rectangle {
        id: handle
        x: Math.max(2, Math.min(parent.width - width - 2,
                                indicator.control.visualPosition * (parent.width - width - 4) + 2))
        y: (parent.height - height) / 2
        width: 16
        height: 16
        radius: width / 2
        color: indicator.control.enabled
               ? (indicator.control.checked
                  ? QtBijou.pearl(indicator.control.palette)
                  : QtBijou.buttonColor(indicator.control.palette,
                                        indicator.control.visualFocus,
                                        indicator.control.pressed,
                                        indicator.control.hovered))
               : QtBijou.disabledButtonColor(indicator.control.palette)
        border.width: 1
        border.color: !indicator.control.enabled ? QtBijou.disabledOutline(indicator.control.palette)
                    : (indicator.control.checked || indicator.control.visualFocus)
                      ? QtBijou.roseDeep(indicator.control.palette)
                      : QtBijou.lace(indicator.control.palette)

        Behavior on x {
            enabled: !indicator.control.pressed
            NumberAnimation { duration: 160; easing.type: Easing.OutCubic }
        }
        Behavior on color { ColorAnimation { duration: 140 } }

        JiraiGlyph {
            kind: "heart"
            anchors.centerIn: parent
            width: 8.5
            height: 8.5
            fillColor: indicator.control.enabled
                       ? (indicator.control.checked
                          ? QtBijou.rose(indicator.control.palette)
                          : QtBijou.lace(indicator.control.palette))
                       : QtBijou.disabledText(indicator.control.palette)
            accentColor: "transparent"
        }
    }
}
