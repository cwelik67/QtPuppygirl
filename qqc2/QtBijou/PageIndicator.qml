// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.PageIndicator {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 4
    spacing: 6

    delegate: JiraiGlyph {
        required property int index
        readonly property bool isCurrent: index === control.currentIndex

        implicitWidth: isCurrent ? 10 : 7
        implicitHeight: isCurrent ? 10 : 7
        anchors.verticalCenter: parent ? parent.verticalCenter : undefined

        kind: isCurrent ? "heart" : "diamond"
        fillColor: isCurrent ? QtBijou.rose(control.palette) : QtBijou.lace(control.palette)
        accentColor: isCurrent ? QtBijou.pearl(control.palette) : "transparent"
        opacity: isCurrent ? 1.0 : control.pressed ? 0.75 : 0.55

        Behavior on opacity { NumberAnimation { duration: 120 } }
    }

    contentItem: Row {
        spacing: control.spacing

        Repeater {
            model: control.count
            delegate: control.delegate
        }
    }
}
