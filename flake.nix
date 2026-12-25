{
  description = "QtBijou: jirai kei Qt 6 style for QtWidgets and Qt Quick Controls";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      inherit (nixpkgs) lib;
      systems = lib.filter (lib.hasSuffix "-linux") lib.systems.flakeExposed;
      forAllSystems = f: lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      version = "git-${self.shortRev or "dirty"}";

      package =
        pkgs:
        pkgs.stdenv.mkDerivation {
          pname = "qtbijou";
          inherit version;
          src = self;

          nativeBuildInputs = [ pkgs.qt6.qtbase ];
          buildInputs = [ pkgs.qt6.qtbase ];
          dontWrapQtApps = true;

          buildPhase = ''
            runHook preBuild
            cd "$NIX_BUILD_TOP/$sourceRoot/src/styleplugin"
            ${pkgs.qt6.qtbase}/bin/qmake6 qtbijoustyleplugin.pro
            make -j"$NIX_BUILD_CORES"
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            cd "$NIX_BUILD_TOP/$sourceRoot"
            install -Dm755 src/styleplugin/libqtbijoustyleplugin.so \
              "$out/${pkgs.qt6.qtbase.qtPluginPrefix}/styles/libqtbijoustyleplugin.so"
            install -Dm644 README.md \
              "$out/share/doc/qtbijou/README.md"
            install -Dm644 LICENSE \
              "$out/share/licenses/qtbijou/LICENSE"
            runHook postInstall
          '';

          meta = {
            description = "QtBijou jirai kei Qt 6 style plugin";
            homepage = "https://github.com/surfaceflinger/QtBijou";
            license = pkgs.lib.licenses.lgpl21Plus;
            platforms = pkgs.lib.platforms.linux;
          };
        };

      qqc2Package =
        pkgs:
        pkgs.stdenvNoCC.mkDerivation {
          pname = "qtbijou-qqc2";
          inherit version;
          src = self;

          dontBuild = true;

          installPhase = ''
            runHook preInstall
            cd "$NIX_BUILD_TOP/$sourceRoot"
            mkdir -p "$out/${pkgs.qt6.qtbase.qtQmlPrefix}"
            cp -r qqc2/QtBijou "$out/${pkgs.qt6.qtbase.qtQmlPrefix}/QtBijou"
            install -Dm644 qqc2/README.md \
              "$out/share/doc/qtbijou-qqc2/README.md"
            install -Dm644 LICENSE \
              "$out/share/licenses/qtbijou-qqc2/LICENSE"
            runHook postInstall
          '';

          meta = {
            description = "QtBijou jirai kei Qt Quick Controls 2 style";
            homepage = "https://github.com/surfaceflinger/QtBijou";
            license = pkgs.lib.licenses.lgpl3Plus;
            platforms = pkgs.lib.platforms.linux;
          };
        };

      qqc2Module =
        {
          lib,
          pkgs,
          ...
        }:
        {
          qt.enable = lib.mkDefault true;
          home.packages = [ (self.lib.mkQqc2Package pkgs) ];
          home.sessionVariables.QT_QUICK_CONTROLS_STYLE = lib.mkForce "QtBijou";
          systemd.user.sessionVariables.QT_QUICK_CONTROLS_STYLE = lib.mkForce "QtBijou";
        };

      homeModule =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        {
          imports = [ qqc2Module ];

          options.qt.qtbijou.envStyleOverride = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = ''
              Whether to force the QtWidgets style with QT_STYLE_OVERRIDE.

              The default is false, which is correct: the platform theme selects
              the style. Setting QT_STYLE_OVERRIDE is a hack that bypasses the
              platform theme and can break applications.
            '';
          };

          config = {
            qt.enable = lib.mkDefault true;
            qt.style.name = lib.mkForce "qtbijou";
            qt.style.package = lib.mkForce [ (self.lib.mkPackage pkgs) ];

            home.sessionVariables.QT_STYLE_OVERRIDE = lib.mkForce (
              if config.qt.qtbijou.envStyleOverride then "QtBijou" else ""
            );
            systemd.user.sessionVariables.QT_STYLE_OVERRIDE = lib.mkForce (
              if config.qt.qtbijou.envStyleOverride then "QtBijou" else ""
            );
          };
        };
    in
    {
      lib.mkPackage = package;
      lib.mkQqc2Package = qqc2Package;

      packages = forAllSystems (pkgs: {
        default = package pkgs;
        qtbijou = package pkgs;
        qtbijou-qqc2 = qqc2Package pkgs;
      });

      homeModules = {
        default = homeModule;
        qtbijou = homeModule;
        qqc2 = qqc2Module;
      };
    };
}
