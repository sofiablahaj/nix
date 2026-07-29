{ pkgs, ... }:

let
  webdesktop = pkgs.writeShellScriptBin "webdesktop" ''
    cage helium --kiosk "https://anura.pro/"
  '';
in
{
  environment.systemPackages = [
    webdesktop
    pkgs.cage
  ];
}
