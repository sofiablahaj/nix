{ pkgs, ... }:

{
  imports = [
    ../apps/steam.nix
  ];
  home.packages = with pkgs; [
    prismlauncher
  ];
}
