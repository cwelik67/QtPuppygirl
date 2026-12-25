// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.MenuSeparator {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 6
    verticalPadding: 4

    contentItem: Item {
        implicitWidth: 188
        implicitHeight: 10

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            width: Math.max(0, (parent.width - 20) * 0.5)
            height: 1
            color: QtBijou.stitch(control.palette)
        }

        JiraiGlyph {
            anchors.centerIn: parent
            width: 16
            height: 10
            kind: "bow"
            withTails: false
            fillColor: QtBijou.rose(control.palette)
            accentColor: QtBijou.pearl(control.palette)
            knotColor: QtBijou.pearl(control.palette)
            strokeColor: QtBijou.roseDeep(control.palette)
        }

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right
            width: Math.max(0, (parent.width - 20) * 0.5)
            height: 1
            color: QtBijou.stitch(control.palette)
        }
    }
}
