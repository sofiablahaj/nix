{ config, pkgs, ... }:

{
  environment.etc."os-release".text = pkgs.lib.mkForce ''
    NAME="${config.system.nixos.distroName}"
    ID="${config.system.nixos.distroId}"
    ID_LIKE="nixos"
    PRETTY_NAME="TetoNix"
    VERSION="${config.system.nixos.version}"
    VERSION_CODENAME="${config.system.nixos.codeName}"
    VERSION_ID="${config.system.nixos.release}"
    BUILD_ID="${config.system.nixos.version}"
    HOME_URL="https://gitlab.com/sofiablahaj/nix"
    SUPPORT_URL="https://nixos.org/community.html"
    BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
  '';
}
