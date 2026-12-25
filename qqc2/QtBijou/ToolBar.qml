// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.ToolBar {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    leftPadding: SafeArea.margins.left + 6
    rightPadding: SafeArea.margins.right + 6

    topPadding: SafeArea.margins.top
        + (control.position === T.ToolBar.Footer ? 5 : 2)
    bottomPadding: SafeArea.margins.bottom
        + (control.position === T.ToolBar.Header ? 5 : 2)

    background: Rectangle {
        implicitHeight: 32
        color: control.palette.window

        LaceTrim {
            width: parent.width
            height: 5
            topEdge: true
            visible: control.position === T.ToolBar.Footer
            laceColor: QtBijou.lace(control.palette)
            stitchColor: QtBijou.stitch(control.palette)
        }

        LaceTrim {
            y: parent.height - height
            width: parent.width
            height: 5
            visible: control.position === T.ToolBar.Header
            laceColor: QtBijou.lace(control.palette)
            stitchColor: QtBijou.stitch(control.palette)
        }
    }
}
