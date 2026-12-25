// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.RoundButton {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 6
    spacing: 6

    icon.width: 16
    icon.height: 16

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display

        icon: control.icon
        defaultIconColor: !control.enabled ? QtBijou.disabledText(control.palette)
            : control.flat && !control.down && !control.checked && !control.highlighted
                ? (control.visualFocus ? control.palette.highlight : control.palette.windowText)
                : control.palette.buttonText
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.buttonText
                               : QtBijou.disabledText(control.palette)
    }

    background: Item {
        implicitWidth: 34
        implicitHeight: 34
        visible: !control.flat || control.down || control.checked || control.highlighted
            || control.visualFocus || (control.enabled && control.hovered)
        scale: control.down ? 0.94 : 1.0
        Behavior on scale { NumberAnimation { duration: 90; easing.type: Easing.OutCubic } }

        // Scalloped lace rosette silhouette for RoundButton
        JiraiGlyph {
            anchors.fill: parent
            kind: "rosette"
            petals: 12
            scallopDepth: 1.7
            fillColor: control.enabled
                       ? QtBijou.buttonColor(control.palette, control.highlighted,
                                             control.down || control.checked,
                                             control.enabled && control.hovered)
                       : QtBijou.disabledButtonColor(control.palette)
            strokeColor: QtBijou.buttonOutline(control.palette,
                                               control.highlighted || control.visualFocus,
                                               control.enabled,
                                               control.enabled && control.hovered)
            accentColor: control.enabled && !control.down
                         ? Qt.alpha(QtBijou.pearl(control.palette), 0.45)
                         : "transparent"
        }
    }
}
