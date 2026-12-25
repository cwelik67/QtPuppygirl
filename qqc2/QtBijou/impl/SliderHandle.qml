// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou

Item {
    id: handle

    property bool pressed
    property bool hovered
    property bool vertical
    property bool visualFocus

    implicitWidth: vertical ? 20 : 24
    implicitHeight: vertical ? 24 : 20

    scale: pressed ? 1.12 : hovered ? 1.06 : 1.0
    Behavior on scale { NumberAnimation { duration: 120; easing.type: Easing.OutBack } }

    JiraiGlyph {
        anchors.fill: parent
        kind: "bow"
        vertical: handle.vertical
        withTails: true
        fillColor: !handle.enabled ? QtBijou.disabledButtonColor(handle.palette)
                 : handle.pressed ? QtBijou.roseDeep(handle.palette)
                 : (handle.hovered || handle.visualFocus) ? Qt.lighter(QtBijou.rose(handle.palette), 1.06)
                 : QtBijou.mergedColors(QtBijou.rose(handle.palette), handle.palette.button, 64)
        accentColor: QtBijou.pearl(handle.palette)
        knotColor: (handle.pressed || handle.hovered || handle.visualFocus)
                   ? QtBijou.pearl(handle.palette)
                   : QtBijou.rose(handle.palette)
        strokeColor: handle.enabled ? QtBijou.roseDeep(handle.palette)
                                    : QtBijou.disabledOutline(handle.palette)
    }

    // Floating heart-charm value bubble while dragging
    Rectangle {
        id: bubble
        visible: handle.pressed && handle.parent && handle.parent.position !== undefined
        x: (parent.width - width) * 0.5
        y: -height - 4
        width: bubbleLabel.implicitWidth + 14
        height: bubbleLabel.implicitHeight + 6
        radius: height * 0.5
        color: handle.palette.toolTipBase
        border.width: 1
        border.color: QtBijou.rose(handle.palette)

        Text {
            id: bubbleLabel
            anchors.centerIn: parent
            text: handle.parent && handle.parent.position !== undefined
                  ? ("♥ " + Math.round(handle.parent.position * 100) + "%")
                  : ""
            font.pixelSize: 10
            color: handle.palette.toolTipText
        }
    }
}
