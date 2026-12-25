// Copyright (C) 2025 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtBijou
import QtBijou.impl as QtBijouImpl

Menu {
    id: menu
    popupType: Qt.platform.pluginName !== "wayland" ? Popup.Window : Popup.Item

    required property Item editor

    QtBijouImpl.UndoAction {
        editor: menu.editor
    }
    QtBijouImpl.RedoAction {
        editor: menu.editor
    }

    MenuSeparator {}

    QtBijouImpl.CutAction {
        editor: menu.editor
    }
    QtBijouImpl.CopyAction {
        editor: menu.editor
    }
    QtBijouImpl.PasteAction {
        editor: menu.editor
    }
    QtBijouImpl.DeleteAction {
        editor: menu.editor
    }

    MenuSeparator {}

    QtBijouImpl.SelectAllAction {
        editor: menu.editor
    }
}
