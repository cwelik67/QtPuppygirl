// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou

Rectangle {
    id: groove

    property Item control
    property real offset
    property real progress
    property real visualProgress

    x: control.horizontal ? 0 : (control.availableWidth - width) / 2
    y: control.horizontal ? (control.availableHeight - height) / 2 : 0

    implicitWidth: control.horizontal ? 160 : 7
    implicitHeight: control.horizontal ? 7 : 160
    width: control.horizontal ? control.availableWidth : implicitWidth
    height: control.horizontal ? implicitHeight : control.availableHeight

    radius: 3.5
    color: groove.control.enabled ? QtBijou.grooveColor(groove.control.palette)
                                  : QtBijou.disabledButtonColor(groove.control.palette)
    border.width: 1
    border.color: groove.control.enabled ? QtBijou.outline(groove.control.palette)
                                         : QtBijou.disabledOutline(groove.control.palette)
    scale: groove.control.horizontal && groove.control.mirrored ? -1 : 1

    Rectangle {
        x: groove.control.horizontal ? groove.offset * parent.width : 0
        y: groove.control.horizontal ? 0 : groove.visualProgress * parent.height
        width: groove.control.horizontal
               ? Math.max(0, groove.progress * parent.width - groove.offset * parent.width)
               : parent.width
        height: groove.control.horizontal
                ? parent.height
                : Math.max(0, groove.progress * parent.height - groove.offset * parent.height)

        radius: 3.5
        color: groove.control.enabled ? QtBijou.rose(groove.control.palette)
                                      : QtBijou.disabledButtonColor(groove.control.palette)
        border.width: 1
        border.color: groove.control.enabled
                      ? QtBijou.roseDeep(groove.control.palette)
                      : QtBijou.disabledOutline(groove.control.palette)
    }
}
