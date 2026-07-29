{ pkgs, lib, ... }:

with lib;
{
  options.tetoNix.apps.thunar.enable = mkEnableOption "Enable thunar file manager";

  config = mkIf tetoNix.apps.thunar.enable {
    home-manager.sharedModules = [
      {
        home.packages = with pkgs; [
          thunar
          thunar-volman
          thunar-vcs-plugin
          thunar-archive-plugin
        ];
      }
    ];
  };
}
