// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.MenuBarItem {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    padding: 6
    horizontalPadding: 9
    spacing: 6

    icon.width: 16
    icon.height: 16

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        alignment: Qt.AlignLeft

        icon: control.icon
        text: control.text
        font: control.font
        defaultIconColor: !control.enabled ? QtBijou.disabledText(control.palette)
                        : (control.down || control.highlighted) ? QtBijou.highlightedText(control.palette)
                                                                : control.palette.windowText
        color: defaultIconColor
    }

    background: Rectangle {
        implicitWidth: 24
        implicitHeight: 22

        radius: 5
        color: (control.down || control.highlighted)
               ? QtBijou.rose(control.palette)
               : QtBijou.roseSoft(control.palette)
        border.width: 1
        border.color: (control.down || control.highlighted)
                      ? QtBijou.roseDeep(control.palette)
                      : QtBijou.rose(control.palette)
        visible: control.down || control.highlighted || (control.enabled && control.hovered)
    }
}
