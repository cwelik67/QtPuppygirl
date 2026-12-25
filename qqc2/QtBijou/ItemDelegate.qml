// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.ItemDelegate {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    padding: 6
    spacing: 6

    icon.width: 16
    icon.height: 16

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        alignment: control.display === IconLabel.IconOnly || control.display === IconLabel.TextUnderIcon ? Qt.AlignCenter : Qt.AlignLeft

        icon: control.icon
        text: control.text
        font: control.font
        color: !control.enabled ? QtBijou.disabledText(control.palette)
             : control.highlighted ? QtBijou.highlightedText(control.palette)
                                   : control.palette.text
    }

    background: Rectangle {
        implicitWidth: 100
        implicitHeight: 24
        radius: 5
        color: control.highlighted ? (control.down ? QtBijou.roseDeep(control.palette) : QtBijou.rose(control.palette))
             : control.down ? QtBijou.buttonColor(control.palette, false, true, true)
             : control.hovered ? QtBijou.roseSoft(control.palette)
                               : control.palette.base
        Behavior on color { ColorAnimation { duration: 100 } }
    }
}
