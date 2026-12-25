# QtBijou

**QtBijou** is a puppygirl Qt 6 style for both QtWidgets and Qt Quick
Controls 2, with procedural paw prints, floppy dog ears, collar-and-bell
slider handles, dog bones, scalloped trim, embroidery stitching and satin
gradients driven by your active `QPalette`. Every motif is drawn in code
(QPainter for QtWidgets, Canvas for Qt Quick), so there are no image assets
to ship. This fork restyles the [upstream](https://github.com/surfaceflinger/QtBijou) jirai kei look into puppygirl:
paw print check marks and tab brooches, ears perched on dials and group
boxes, a studded collar with a gold bell for sliders, and bones in
separators and progress bars.

### QtWidgets

![QtBijou QtWidgets dark](screenshots/widgets-dark.png)

![QtBijou QtWidgets light](screenshots/widgets-light.png)

### Qt Quick Controls 2

![QtBijou QQC2 dark](screenshots/qqc2-dark.png)

![QtBijou QQC2 light](screenshots/qqc2-light.png)

It is forked from [randrew/phantomstyle](https://github.com/randrew/phantomstyle)
(via its Qt 6 port) and retains PhantomStyle's CIELUV color derivation, flat
palette swatch cache, and dependency-free single-plugin architecture.

## Usage

### Built into an application

Add `src/qtbijou/qtbijou.pri` to your qmake `.pro` file. There are no additional
dependencies, and `QtBijouStyle` can be constructed before `QApplication`.

### As a QStylePlugin

Build [qtbijoustyleplugin.pro](src/styleplugin/qtbijoustyleplugin.pro) to produce
`libqtbijoustyleplugin.so` (style key `qtbijou`).

### Nix flake

The flake exposes the Qt 6 style plugin, the Qt Quick Controls 2 style, and
Home Manager modules:

```nix
inputs.qtbijou.url = "github:cwelik67/QtBijou";

# in a Home Manager configuration
imports = [ inputs.qtbijou.homeModules.default ];
```

Importing `homeModules.default` installs the QtWidgets plugin, sets
`qt.style.name` to `qtbijou`, installs the Qt Quick Controls 2 style, and sets
`QT_QUICK_CONTROLS_STYLE=QtBijou`. It leaves the platform theme alone so it
works alongside platform themes such as qt6ct.

By default `QT_STYLE_OVERRIDE` is forced empty so qt6ct's
`Appearance.style=qtbijou` selects the style. Set
`qt.qtbijou.envStyleOverride = true` only when you explicitly need to force
`QT_STYLE_OVERRIDE=QtBijou`.

The Qt Quick style can be enabled without the QtWidgets style:

```nix
imports = [ inputs.qtbijou.homeModules.qqc2 ];
```

The packages can also be built directly:

```sh
nix build github:cwelik67/QtBijou#qtbijou
nix build github:cwelik67/QtBijou#qtbijou-qqc2
```

## Palette integration

QtBijou adapts to both dark and light `QPalette`s:

* `QPalette::LinkVisited` drives the primary paw pink accents (falling back to
  `Highlight` on generic palettes).
* `QPalette::Midlight` drives cream trim and embroidery tones (falling back to
  contrast-derived outlines).

## Compatibility

Tested with Qt 6.12 on Linux. Requires C++11.

## License

LGPL 2.1 (QtWidgets style, derived from PhantomStyle) and LGPL 3.0 / GPL
(QQC2 style, derived from Qt's Fusion QML style).

```
QtBijou (derived from Phantom Style, Copyright (C) 2019 Andrew Richards)

This library is free software; you can redistribute it and/or
modify it under the terms of the GNU Library General Public
License as published by the Free Software Foundation; either
version 2 of the License, or (at your option) any later version.

This library is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Library General Public License for more details.

You should have received a copy of the GNU Library General Public
License along with this library; if not, write to the
Free Software Foundation, Inc., 51 Franklin St, Fifth Floor,
Boston, MA  02110-1301, USA.
```
