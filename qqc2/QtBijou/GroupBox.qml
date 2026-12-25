// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtBijou
import QtBijou.impl

T.GroupBox {
    id: control

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding,
                            implicitLabelWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    spacing: 6
    padding: 12
    topPadding: padding + (implicitLabelWidth > 0 ? implicitLabelHeight + spacing : 0)

    label: Row {
        x: control.leftPadding
        spacing: 6

        Text {
            text: control.title
            font: control.font
            color: control.enabled ? control.palette.windowText : QtBijou.disabledText(control.palette)
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
        }

        JiraiGlyph {
            kind: "sparkle"
            anchors.verticalCenter: parent.verticalCenter
            width: 7
            height: 7
            fillColor: QtBijou.rose(control.palette)
            accentColor: "transparent"
            visible: control.title.length > 0
        }
    }

    background: Rectangle {
        y: control.topPadding - control.bottomPadding
        width: control.width
        height: control.height - control.topPadding + control.bottomPadding

        radius: 9
        color: QtBijou.cardColor(control.palette)
        border.width: 1
        border.color: control.enabled ? QtBijou.outline(control.palette)
                                      : QtBijou.disabledOutline(control.palette)

        StitchedBorder {
            anchors.fill: parent
            inset: 3.5
            radius: 6
            stitchColor: QtBijou.stitch(control.palette)
            sparkleColor: QtBijou.rose(control.palette)
            cornerSparkles: true
        }

        // Miniature satin ribbon bow perched on the top-right corner
        JiraiGlyph {
            kind: "bow"
            withTails: false
            x: parent.width - 23
            y: -4.5
            width: 17
            height: 11
            fillColor: QtBijou.rose(control.palette)
            accentColor: QtBijou.pearl(control.palette)
            knotColor: QtBijou.pearl(control.palette)
            strokeColor: QtBijou.roseDeep(control.palette)
            visible: control.enabled && parent.width >= 90 && parent.height >= 36
        }
    }
}
