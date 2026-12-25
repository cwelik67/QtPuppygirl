// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.Frame {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 10

    background: Rectangle {
        radius: 7
        color: QtBijou.cardColor(control.palette)
        border.width: 1
        border.color: QtBijou.outline(control.palette)

        StitchedBorder {
            anchors.fill: parent
            inset: 3
            radius: 5
            stitchColor: QtBijou.stitch(control.palette)
        }
    }
}
