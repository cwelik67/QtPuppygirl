// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.ToolSeparator {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: control.vertical ? 6 : 2
    verticalPadding: control.vertical ? 2 : 6

    contentItem: Item {
        implicitWidth: control.vertical ? 6 : 16
        implicitHeight: control.vertical ? 16 : 6

        Rectangle {
            anchors.centerIn: parent
            width: control.vertical ? 1 : parent.width
            height: control.vertical ? parent.height : 1
            color: QtBijou.stitch(control.palette)
        }

        PuppyGlyph {
            anchors.centerIn: parent
            width: control.vertical ? 10 : 14
            height: 8
            kind: "bone"
            fillColor: QtBijou.rose(control.palette)
        }
    }
}
