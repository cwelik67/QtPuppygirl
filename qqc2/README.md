# QtBijou Qt Quick Controls style

This directory contains the Qt Quick Controls 2 counterpart to the QtBijou
QtWidgets style. It is based on Qt's Fusion style and keeps the original Qt
license headers on the derived files.

## Usage

Point `QML2_IMPORT_PATH` at this directory and select the style:

```sh
QML2_IMPORT_PATH=/path/to/qtbijou/qqc2 \
QT_QUICK_CONTROLS_STYLE=QtBijou \
qml qqc2/demo/Main.qml
```

The flake exposes the same files as `qtbijou-qqc2`, installed under the
Qt QML prefix as `QtBijou`.

## Coverage

All standard Qt Quick Controls are implemented, including buttons, check
boxes, radio buttons, switches, tabs, menus, combo boxes, spin boxes, sliders,
progress bars, busy indicators, dials, scroll bars, text fields and delegates.

Kirigami-specific components are not part of Qt Quick Controls and are not
covered by this style. They use `Kirigami.Theme` and custom QML, so they need
to be themed through the KDE color scheme or application-specific QML.

## Demo

`demo/Main.qml` is a small manual test scene. It expects the style to be
available on the QML import path.
