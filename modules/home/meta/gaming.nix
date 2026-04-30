{ pkgs, ... }:

{
  imports = [
    ../steam/homemgr.nix # This is the only one that works for some reason
  ];
  home.packages = with pkgs; [
    prismlauncher
    #steam-devices-udev-rules
  ];
}
