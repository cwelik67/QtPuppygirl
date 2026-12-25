// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou

Rectangle {
    id: panel

    property Item control
    property bool highlighted: control.highlighted

    readonly property bool isChecked: Boolean(control.checked)
    readonly property bool isDown: Boolean(control.down || control.checked)
    readonly property bool isHovered: Boolean(control.enabled && control.hovered)
    readonly property bool isEmphasized: Boolean(panel.highlighted || control.visualFocus)
    readonly property color fillBase: control.enabled
                                      ? QtBijou.buttonColor(control.palette, panel.highlighted,
                                                            panel.isDown, panel.isHovered)
                                      : QtBijou.disabledButtonColor(control.palette)

    visible: !control.flat || panel.isDown || panel.isHovered
    scale: control.down ? 0.975 : 1.0
    Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutCubic } }

    implicitWidth: 80
    implicitHeight: 27

    radius: 7
    gradient: Gradient {
        GradientStop {
            position: 0.0
            color: panel.isDown ? Qt.darker(panel.fillBase, 1.05)
                                : Qt.lighter(panel.fillBase, 1.09)
            Behavior on color { ColorAnimation { duration: 120 } }
        }
        GradientStop {
            position: 1.0
            color: panel.isDown ? Qt.lighter(panel.fillBase, 1.03)
                                : Qt.darker(panel.fillBase, 1.08)
            Behavior on color { ColorAnimation { duration: 120 } }
        }
    }

    border.width: panel.isEmphasized ? 1.2 : 1
    border.color: QtBijou.buttonOutline(control.palette, panel.isEmphasized || panel.isChecked,
                                        control.enabled, panel.isHovered)
    Behavior on border.color { ColorAnimation { duration: 120 } }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: Math.max(1, parent.radius - 1)
        color: "transparent"
        border.width: 1
        border.color: Qt.alpha(QtBijou.pearl(control.palette), 0.38)
        visible: control.enabled && !panel.isDown
    }

    StitchedBorder {
        anchors.fill: parent
        inset: 2.5
        radius: Math.max(1.5, parent.radius - 2)
        stitchColor: QtBijou.rose(control.palette)
        visible: control.enabled && panel.isEmphasized && parent.width >= 28 && parent.height >= 18
    }

    JiraiGlyph {
        kind: "sparkle"
        x: 5
        y: (parent.height - height) / 2
        width: 6.5
        height: 6.5
        fillColor: QtBijou.rose(control.palette)
        accentColor: "transparent"
        visible: control.enabled && panel.highlighted && parent.width >= 58
    }

    JiraiGlyph {
        kind: "sparkle"
        x: parent.width - width - 5
        y: (parent.height - height) / 2
        width: 6.5
        height: 6.5
        fillColor: QtBijou.rose(control.palette)
        accentColor: "transparent"
        visible: control.enabled && panel.highlighted && parent.width >= 58
    }

    // Cute corner heart charm pin on toggled buttons
    JiraiGlyph {
        kind: "heart"
        x: parent.width - width - 3.5
        y: 3
        width: 6
        height: 5.5
        fillColor: QtBijou.rose(control.palette)
        strokeColor: QtBijou.roseDeep(control.palette)
        accentColor: QtBijou.pearl(control.palette)
        visible: control.enabled && panel.isChecked && !panel.highlighted && parent.width >= 30 && parent.height >= 18
    }
}
