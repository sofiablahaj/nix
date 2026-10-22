{
  description = "An iwd network applet for linux systems";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          iwqt = pkgs.stdenv.mkDerivation {
            pname = "iwqt";
            version = "0.0.5";

            src = pkgs.fetchFromGitHub {
              owner = "FinGu";
              repo = "iwqt";
              rev = "v0.0.5";
              hash = "sha256-1BmceGyLkLYzKNdgxeKnTUESNC979Av94OBrqLoKBlc=";
            };

            nativeBuildInputs = [
              pkgs.meson
              pkgs.ninja
              pkgs.pkg-config
              pkgs.cmake
              pkgs.qt6.wrapQtAppsHook
            ];

            buildInputs = [
              pkgs.qt6.qtbase
              pkgs.qt6.qtsvg
              pkgs.sdbus-cpp_2
              pkgs.iwd
            ];

            meta = with pkgs.lib; {
              description = "An iwd network applet for linux systems";
              homepage = "https://github.com/FinGu/iwqt";
              license = licenses.gpl3Only;
              platforms = platforms.linux;
              maintainers = [ ];
            };
          };
        };
        defaultPackage = self.packages.${system}.iwqt;
      }
    );
}
