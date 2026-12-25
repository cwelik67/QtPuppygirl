// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.DoubleSpinBox {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             up.implicitIndicatorHeight + down.implicitIndicatorHeight)

    padding: 4
    leftPadding: padding + (control.mirrored ? (up.indicator ? up.indicator.width : 0) : 0)
    rightPadding: padding + (!control.mirrored ? (up.indicator ? up.indicator.width : 0) : 0)

    validator: DoubleValidator {
        locale: control.locale.name
        bottom: Math.min(control.from, control.to)
        top: Math.max(control.from, control.to)
        decimals: control.decimals
    }

    contentItem: TextInput {
        z: 2
        text: control.displayText

        font: control.font
        color: control.enabled ? control.palette.text : QtBijou.disabledText(control.palette)
        selectionColor: QtBijou.rose(control.palette)
        selectedTextColor: control.palette.highlightedText
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter

        readOnly: !control.editable
        validator: control.validator
        inputMethodHints: control.inputMethodHints
        clip: width < implicitWidth

        ContextMenu.menu: TextEditingContextMenu {
            editor: parent
        }
    }

    up.indicator: Rectangle {
        x: control.mirrored ? 1 : control.width - width - 1
        y: 1
        height: control.height / 2 - 1
        implicitWidth: 18
        implicitHeight: 12
        topRightRadius: control.mirrored ? 0 : 4
        topLeftRadius: control.mirrored ? 4 : 0

        color: control.up.pressed ? QtBijou.buttonColor(control.palette, true, true, true)
             : control.up.hovered ? QtBijou.buttonColor(control.palette, false, false, true)
                                  : "transparent"

        PuppyGlyph {
            anchors.centerIn: parent
            width: 8
            height: 8
            kind: "arrow"
            arrowRotation: 180
            fillColor: control.enabled && parent.enabled
                       ? (control.up.hovered || control.up.pressed ? QtBijou.rose(control.palette)
                                                                   : QtBijou.lace(control.palette))
                       : QtBijou.disabledText(control.palette)
        }
    }

    down.indicator: Rectangle {
        x: control.mirrored ? 1 : control.width - width - 1
        y: control.height - height - 1
        height: control.height / 2 - 1
        implicitWidth: 18
        implicitHeight: 12
        bottomRightRadius: control.mirrored ? 0 : 4
        bottomLeftRadius: control.mirrored ? 4 : 0

        color: control.down.pressed ? QtBijou.buttonColor(control.palette, true, true, true)
             : control.down.hovered ? QtBijou.buttonColor(control.palette, false, false, true)
                                    : "transparent"

        PuppyGlyph {
            anchors.centerIn: parent
            width: 8
            height: 8
            kind: "arrow"
            fillColor: control.enabled && parent.enabled
                       ? (control.down.hovered || control.down.pressed ? QtBijou.rose(control.palette)
                                                                       : QtBijou.lace(control.palette))
                       : QtBijou.disabledText(control.palette)
        }
    }

    background: Rectangle {
        implicitWidth: 120
        implicitHeight: 26

        radius: 5
        color: control.enabled ? control.palette.base : control.palette.window
        border.width: control.activeFocus ? 1.2 : 1
        border.color: !control.enabled ? QtBijou.disabledOutline(control.palette)
                    : control.activeFocus ? QtBijou.rose(control.palette)
                    : control.hovered ? QtBijou.lace(control.palette)
                                      : QtBijou.outline(control.palette)
        Behavior on border.color { ColorAnimation { duration: 120 } }

        Rectangle {
            x: control.mirrored ? 1 : parent.width - width - 1
            y: 1
            width: Math.max(control.up.indicator ? control.up.indicator.width : 0,
                            control.down.indicator ? control.down.indicator.width : 0) + 1
            height: parent.height - 2
            topRightRadius: control.mirrored ? 0 : 4
            bottomRightRadius: control.mirrored ? 0 : 4
            topLeftRadius: control.mirrored ? 4 : 0
            bottomLeftRadius: control.mirrored ? 4 : 0

            color: control.enabled
                   ? QtBijou.buttonColor(control.palette, control.visualFocus, false,
                                         control.up.hovered || control.down.hovered)
                   : QtBijou.disabledButtonColor(control.palette)

            Rectangle {
                x: control.mirrored ? parent.width - 1 : 0
                height: parent.height
                width: 1
                color: control.enabled ? QtBijou.outline(control.palette)
                                       : QtBijou.disabledOutline(control.palette)
            }
        }
    }
}
