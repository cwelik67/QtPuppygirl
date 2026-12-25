// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.Dialog {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding,
                            implicitHeaderWidth,
                            implicitFooterWidth)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding
                             + (implicitHeaderHeight > 0 ? implicitHeaderHeight + spacing : 0)
                             + (implicitFooterHeight > 0 ? implicitFooterHeight + spacing : 0))

    padding: 10

    background: Rectangle {
        color: control.palette.window
        border.color: QtBijou.rose(control.palette)
        border.width: 1
        radius: 8

        StitchedBorder {
            anchors.fill: parent
            inset: 3.5
            radius: 5.5
            stitchColor: QtBijou.stitch(control.palette)
            sparkleColor: QtBijou.rose(control.palette)
            cornerSparkles: true
        }
    }

    header: Label {
        text: control.title
        visible: control.title && parent?.parent === T.Overlay.overlay
        elide: Label.ElideRight
        font.bold: true
        padding: 10
        bottomPadding: 10
        background: Rectangle {
            color: control.palette.window
            topLeftRadius: 8
            topRightRadius: 8

            LaceTrim {
                y: parent.height - height
                width: parent.width
                height: 5
                laceColor: QtBijou.lace(control.palette)
                stitchColor: QtBijou.stitch(control.palette)
            }
        }
    }

    footer: DialogButtonBox {
        visible: count > 0
    }

    T.Overlay.modal: Rectangle {
        color: Qt.rgba(0, 0, 0, 36 / 255)
    }

    T.Overlay.modeless: Rectangle {
        color: Qt.rgba(0, 0, 0, 18 / 255)
    }
}
