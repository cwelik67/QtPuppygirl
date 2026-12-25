// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only

import QtQuick
import QtBijou

Rectangle {
    implicitWidth: 120
    implicitHeight: 26

    required property Item control

    radius: 6
    color: control.enabled ? control.palette.base : control.palette.window
    border.width: control.activeFocus ? 1.2 : 1
    border.color: !control.enabled ? QtBijou.disabledOutline(control.palette)
                : control.activeFocus ? QtBijou.rose(control.palette)
                : control.hovered ? QtBijou.lace(control.palette)
                                  : QtBijou.outline(control.palette)
    Behavior on border.color { ColorAnimation { duration: 120 } }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 1
        radius: 5
        color: "transparent"
        border.width: 1
        border.color: QtBijou.roseSoft(control.palette)
        visible: control.enabled && control.activeFocus
    }

    JiraiGlyph {
        kind: "sparkle"
        x: parent.width - width - 3
        y: 3
        width: 5.5
        height: 5.5
        fillColor: QtBijou.rose(control.palette)
        accentColor: "transparent"
        visible: control.enabled && control.activeFocus && parent.width >= 36
    }
}
