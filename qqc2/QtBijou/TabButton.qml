// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.TabButton {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 5
    horizontalPadding: 10
    topPadding: 7
    spacing: 6

    icon.width: 16
    icon.height: 16

    z: control.checked ? 1 : 0

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display

        icon: control.icon
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.buttonText : QtBijou.disabledText(control.palette)
    }

    background: Rectangle {
        readonly property bool isFooter: control.TabBar.position === T.TabBar.Footer
        y: control.checked || isFooter ? 0 : 2
        implicitHeight: 28
        height: control.height - (control.checked ? 0 : 2)

        topLeftRadius: isFooter ? 0 : 7
        topRightRadius: isFooter ? 0 : 7
        bottomLeftRadius: isFooter ? 7 : 0
        bottomRightRadius: isFooter ? 7 : 0

        border.width: 1
        border.color: !control.enabled ? QtBijou.disabledOutline(control.palette)
                    : (control.checked || control.visualFocus) ? QtBijou.rose(control.palette)
                    : control.hovered ? QtBijou.lace(control.palette)
                                      : QtBijou.outline(control.palette)
        color: !control.enabled ? QtBijou.disabledButtonColor(control.palette)
             : control.checked ? QtBijou.tabFrameColor(control.palette)
             : control.hovered ? QtBijou.buttonColor(control.palette, false, false, true)
                               : Qt.darker(QtBijou.tabFrameColor(control.palette), 1.07)
        Behavior on color { ColorAnimation { duration: 120 } }
        Behavior on border.color { ColorAnimation { duration: 120 } }

        // Satin rose crown stripe on active tab
        Rectangle {
            x: 5
            y: parent.isFooter ? parent.height - height - 1 : 1
            width: Math.max(0, parent.width - 10)
            height: 3
            radius: 1.5
            color: QtBijou.rose(control.palette)
            visible: control.checked
        }

        // Miniature heart brooch flanked by tiny pearl dots
        JiraiGlyph {
            kind: "heart"
            anchors.horizontalCenter: parent.horizontalCenter
            y: parent.isFooter ? parent.height - height - 2 : 2
            width: 7
            height: 6
            fillColor: QtBijou.rose(control.palette)
            strokeColor: QtBijou.roseDeep(control.palette)
            accentColor: QtBijou.pearl(control.palette)
            visible: control.checked && parent.width >= 30
        }

        Rectangle {
            x: parent.width * 0.5 - 8
            y: parent.isFooter ? parent.height - 5 : 4
            width: 2
            height: 2
            radius: 1
            color: QtBijou.pearl(control.palette)
            visible: control.checked && parent.width >= 50
        }

        Rectangle {
            x: parent.width * 0.5 + 6
            y: parent.isFooter ? parent.height - 5 : 4
            width: 2
            height: 2
            radius: 1
            color: QtBijou.pearl(control.palette)
            visible: control.checked && parent.width >= 50
        }
    }
}
