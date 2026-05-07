{ pkgs, ... }:

{
  home.packages = with pkgs; [
    thunar
    thunar-volman
    thunar-vcs-plugin
    thunar-archive-plugin
  ];
}
