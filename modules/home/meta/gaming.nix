{ pkgs, ... }:

{
  imports = [
    #../apps/steam.nix # Does not work in Home Manager
  ];
  home.packages = with pkgs; [
    prismlauncher
    #steam-devices-udev-rules
  ];
}
