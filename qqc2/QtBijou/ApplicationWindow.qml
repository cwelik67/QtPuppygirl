// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Window
import QtQuick.Templates as T
import QtBijou
import QtBijou.impl

T.ApplicationWindow {
    id: window

    color: window.palette.window

    // Ultra-subtle satin vertical pinstripe weave inspired by velvet blouse fabric
    background: Canvas {
        property color stripeCol: QtBijou.isLightPalette(window.palette)
                                  ? Qt.rgba(1, 1, 1, 0.24)
                                  : Qt.alpha(QtBijou.rose(window.palette), 0.035)
        onStripeColChanged: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onPaint: {
            const ctx = getContext("2d");
            ctx.reset();
            const pitch = 24;
            ctx.fillStyle = stripeCol;
            for (let x = 0; x < width; x += pitch) {
                ctx.fillRect(x, 0, pitch * 0.5, height);
            }
        }
    }
}
