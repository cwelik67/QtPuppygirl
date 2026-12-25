// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou

Rectangle {
    id: indicator

    property Item control

    readonly property bool isChecked: indicator.control.checkState === Qt.Checked
                                      || (indicator.control.checked && indicator.control.checkState === undefined)
    readonly property bool isPartial: indicator.control.checkState === Qt.PartiallyChecked
    readonly property bool isHovered: Boolean(indicator.control.enabled && indicator.control.hovered)

    onIsCheckedChanged: {
        if (isChecked && visible)
            burstAnim.restart();
    }

    implicitWidth: 16
    implicitHeight: 16

    radius: 4.5
    color: !control.enabled ? control.palette.window
         : (control.down || isChecked || isPartial) ? QtBijou.roseSoft(control.palette)
         : isHovered ? QtBijou.cardColor(control.palette)
                     : control.palette.base
    Behavior on color { ColorAnimation { duration: 120 } }

    border.width: 1
    border.color: !control.enabled ? QtBijou.disabledOutline(control.palette)
                : (control.visualFocus || isChecked || isPartial) ? QtBijou.rose(control.palette)
                : isHovered ? QtBijou.lace(control.palette)
                            : QtBijou.outline(control.palette)
    Behavior on border.color { ColorAnimation { duration: 120 } }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: 3.5
        color: "transparent"
        border.width: 1
        border.color: Qt.alpha(QtBijou.pearl(control.palette), 0.42)
        visible: control.enabled && (indicator.isChecked || indicator.isHovered)
    }

    // Tiny corner pearl dots when checked
    Rectangle {
        x: 2.2; y: 2.2; width: 1.6; height: 1.6; radius: 0.8
        color: QtBijou.pearl(control.palette)
        visible: control.enabled && indicator.isChecked
    }
    Rectangle {
        x: parent.width - 3.8; y: 2.2; width: 1.6; height: 1.6; radius: 0.8
        color: QtBijou.pearl(control.palette)
        visible: control.enabled && indicator.isChecked
    }

    // Celebratory 4-sparkle burst when checked
    Item {
        id: burst
        anchors.centerIn: parent
        width: 26
        height: 26
        opacity: 0
        scale: 0.5

        SequentialAnimation {
            id: burstAnim
            ParallelAnimation {
                NumberAnimation { target: burst; property: "scale"; from: 0.55; to: 1.18; duration: 240; easing.type: Easing.OutCubic }
                SequentialAnimation {
                    NumberAnimation { target: burst; property: "opacity"; from: 0; to: 0.95; duration: 70 }
                    NumberAnimation { target: burst; property: "opacity"; from: 0.95; to: 0; duration: 190 }
                }
            }
        }

        Repeater {
            model: 4
            delegate: JiraiGlyph {
                required property int index
                readonly property real ang: index * Math.PI * 0.5 + Math.PI * 0.25
                kind: "sparkle"
                width: 6
                height: 6
                x: burst.width * 0.5 + Math.cos(ang) * 10 - width * 0.5
                y: burst.height * 0.5 + Math.sin(ang) * 10 - height * 0.5
                fillColor: QtBijou.rose(control.palette)
                accentColor: "transparent"
            }
        }
    }

    JiraiGlyph {
        id: heart
        kind: "heart"
        anchors.centerIn: parent
        width: parent.width - 4
        height: parent.height - 4
        fillColor: control.enabled ? QtBijou.rose(control.palette)
                                   : QtBijou.disabledText(control.palette)
        strokeColor: control.enabled ? QtBijou.roseDeep(control.palette) : "transparent"
        accentColor: control.enabled ? QtBijou.pearl(control.palette) : "transparent"
        scale: indicator.isChecked ? 1.0 : 0.0
        opacity: indicator.isChecked ? 1.0 : 0.0
        Behavior on scale { NumberAnimation { duration: 180; easing.type: Easing.OutBack } }
        Behavior on opacity { NumberAnimation { duration: 110 } }
    }

    Item {
        anchors.centerIn: parent
        width: parent.width - 6
        height: 6
        visible: indicator.isPartial

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            height: 2
            radius: 1
            color: control.enabled ? QtBijou.rose(control.palette)
                                   : QtBijou.disabledText(control.palette)
        }

        JiraiGlyph {
            kind: "diamond"
            anchors.centerIn: parent
            width: 6
            height: 6
            fillColor: control.enabled ? QtBijou.rose(control.palette)
                                       : QtBijou.disabledText(control.palette)
        }
    }
}
