// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.MenuItem {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    padding: 6
    horizontalPadding: 8
    spacing: 6

    icon.width: 16
    icon.height: 16

    contentItem: MenuItemIconLabel {
        readonly property real arrowPadding: control.subMenu && control.arrow ? control.arrow.width + control.spacing : 0
        readonly property real indicatorPadding: control.checkable && control.indicator ? control.indicator.width + control.spacing : 0
        leftPadding: !control.mirrored ? indicatorPadding : arrowPadding
        rightPadding: control.mirrored ? indicatorPadding : arrowPadding

        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        alignment: Qt.AlignLeft

        icon: control.icon
        text: control.text
        font: control.font
        color: !control.enabled ? QtBijou.disabledText(control.palette)
             : control.down || control.highlighted ? QtBijou.highlightedText(control.palette)
                                                   : control.palette.text
        menuItem: control
    }

    arrow: PuppyGlyph {
        x: control.mirrored ? control.padding : control.width - width - control.padding
        y: control.topPadding + (control.availableHeight - height) / 2
        width: 10
        height: 10
        kind: "arrow"
        arrowRotation: control.mirrored ? 90 : -90
        visible: control.subMenu
        fillColor: !control.enabled ? QtBijou.disabledText(control.palette)
                 : control.down || control.highlighted ? QtBijou.highlightedText(control.palette)
                                                       : QtBijou.lace(control.palette)
    }

    indicator: CheckIndicator {
        x: control.mirrored ? control.width - width - control.rightPadding : control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        control: control
        visible: control.checkable
    }

    background: Rectangle {
        implicitWidth: 200
        implicitHeight: 24

        radius: 5
        color: control.down ? QtBijou.roseDeep(control.palette)
                            : QtBijou.rose(control.palette)
        border.width: 1
        border.color: QtBijou.roseDeep(control.palette)
        visible: control.down || control.highlighted
    }
}
