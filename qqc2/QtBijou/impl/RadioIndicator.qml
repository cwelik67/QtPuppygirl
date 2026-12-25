// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou

Item {
    id: indicator

    property Item control
    readonly property bool isChecked: Boolean(indicator.control.checked)
    readonly property bool isHovered: Boolean(indicator.control.enabled && indicator.control.hovered)

    implicitWidth: 17
    implicitHeight: 17

    // Cute 8-petal scalloped lace medallion rim
    JiraiGlyph {
        anchors.fill: parent
        kind: "rosette"
        petals: 8
        scallopDepth: 1.25
        fillColor: !control.enabled ? control.palette.window
                 : (control.down || indicator.isChecked) ? QtBijou.roseSoft(control.palette)
                 : indicator.isHovered ? QtBijou.cardColor(control.palette)
                                       : control.palette.base
        strokeColor: !control.enabled ? QtBijou.disabledOutline(control.palette)
                   : (control.visualFocus || indicator.isChecked) ? QtBijou.rose(control.palette)
                   : indicator.isHovered ? QtBijou.lace(control.palette)
                                         : QtBijou.outline(control.palette)
        accentColor: indicator.isChecked
                     ? Qt.alpha(QtBijou.pearl(control.palette), 0.55)
                     : Qt.alpha(QtBijou.stitch(control.palette), 0.65)
    }

    JiraiGlyph {
        kind: "sparkle"
        anchors.centerIn: parent
        width: parent.width - 6
        height: parent.height - 6
        fillColor: control.enabled ? QtBijou.rose(control.palette)
                                   : QtBijou.disabledText(control.palette)
        accentColor: control.enabled ? QtBijou.pearl(control.palette) : "transparent"
        scale: indicator.isChecked ? 1.0 : 0.0
        rotation: indicator.isChecked ? 0 : -45
        opacity: indicator.isChecked ? 1.0 : 0.0
        Behavior on scale { NumberAnimation { duration: 190; easing.type: Easing.OutBack } }
        Behavior on rotation { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
        Behavior on opacity { NumberAnimation { duration: 110 } }
    }
}
