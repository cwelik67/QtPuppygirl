// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtBijou

T.HeaderViewDelegate {
    id: control

    // same as AbstractButton.qml
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    padding: 8

    highlighted: selected

    background: Rectangle {
        color: control.enabled
               ? QtBijou.buttonColor(control.palette, control.highlighted,
                                     control.pressed, control.hovered)
               : QtBijou.disabledButtonColor(control.palette)
        border.width: 1
        border.color: control.enabled ? QtBijou.outline(control.palette)
                                      : QtBijou.disabledOutline(control.palette)
    }

    contentItem: Label {
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: control.enabled ? control.palette.buttonText : QtBijou.disabledText(control.palette)
        text: control.headerView.textRole ? control.model[control.headerView.textRole] : control.model.display
    }
}
