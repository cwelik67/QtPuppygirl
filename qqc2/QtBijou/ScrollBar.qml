// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.ScrollBar {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 2
    visible: control.policy !== T.ScrollBar.AlwaysOff
    minimumSize: control.orientation === Qt.Horizontal
                 ? (control.width > 0 ? control.height / control.width : 0)
                 : (control.height > 0 ? control.width / control.height : 0)

    contentItem: Rectangle {
        id: thumb
        implicitWidth: 10
        implicitHeight: 10
        visible: control.size < 1.0 || control.policy === T.ScrollBar.AlwaysOn

        radius: Math.min(5, Math.min(width, height) * 0.5)
        color: control.pressed
               ? QtBijou.buttonColor(control.palette, true, true, true)
               : QtBijou.buttonColor(control.palette, false, false, control.hovered)
        border.width: 1
        border.color: (control.pressed || control.hovered)
                      ? QtBijou.rose(control.palette)
                      : QtBijou.outline(control.palette)
        Behavior on border.color { ColorAnimation { duration: 120 } }

        // Heart-centered corset grip (◇ ♥ ◇)
        readonly property bool isHoriz: control.orientation === Qt.Horizontal
        readonly property real extent: isHoriz ? width : height

        JiraiGlyph {
            kind: "heart"
            anchors.centerIn: parent
            width: 6.5
            height: 6
            fillColor: (control.pressed || control.hovered)
                       ? QtBijou.pearl(control.palette)
                       : QtBijou.rose(control.palette)
            accentColor: "transparent"
            visible: thumb.extent >= 18
        }

        JiraiGlyph {
            kind: "diamond"
            width: 4
            height: 4
            x: thumb.isHoriz ? (parent.width - width) * 0.5 - 7.5 : (parent.width - width) * 0.5
            y: thumb.isHoriz ? (parent.height - height) * 0.5 : (parent.height - height) * 0.5 - 7.5
            fillColor: QtBijou.lace(control.palette)
            visible: thumb.extent >= 30
        }

        JiraiGlyph {
            kind: "diamond"
            width: 4
            height: 4
            x: thumb.isHoriz ? (parent.width - width) * 0.5 + 7.5 : (parent.width - width) * 0.5
            y: thumb.isHoriz ? (parent.height - height) * 0.5 : (parent.height - height) * 0.5 + 7.5
            fillColor: QtBijou.lace(control.palette)
            visible: thumb.extent >= 30
        }
    }

    background: Rectangle {
        implicitWidth: control.orientation === Qt.Vertical ? 14 : 0
        implicitHeight: control.orientation === Qt.Horizontal ? 14 : 0
        color: QtBijou.grooveColor(control.palette)
        opacity: 0.45
    }
}
