{
  description = "Material-ish window decoration theme for KWin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          material-decoration = pkgs.stdenv.mkDerivation {
            pname = "material-decoration";
            version = "26.11.19";

            src = pkgs.fetchFromGitHub {
              owner = "guiodic";
              repo = "material-decoration";
              rev = "26.11.19";
              hash = "sha256-NOjWQeX6iUnUExTLK/zJ7pZz7feRaSLtDlLDxBIASmU=";
            };

            nativeBuildInputs = with pkgs; [
              cmake
              kdePackages.extra-cmake-modules
              kdePackages.wrapQtAppsHook
            ];

            buildInputs = with pkgs.kdePackages; [
              qtbase
              qtdeclarative
              qttools
              kdecoration
              kconfig
              kcoreaddons
              kiconthemes
              kguiaddons
              ki18n
              kwindowsystem
              kconfigwidgets
              kcmutils
            ];

            meta = with pkgs.lib; {
              description = "Material-ish window decoration theme for KWin";
              homepage = "https://github.com/guiodic/material-decoration";
              license = licenses.gpl2Only;
              platforms = platforms.linux;
              maintainers = [ ];
            };
          };
        };
        defaultPackage = self.packages.${system}.material-decoration;
      }
    );
}
