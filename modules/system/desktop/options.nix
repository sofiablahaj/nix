{ lib, ... }:

with lib;

let
  cfg = config.tetoNix.desktop;
in
{
  options.tetoNix.desktop = {
    gnome.enable = mkEnableOption "Enable GNOME desktop";
    kde.enable = mkEnableOption "Enable KDE Plasma desktop";
    sway.enable = mkEnableOption "Enable Swayfx wm";
    hyprland.enable = mkEnableOption "Enable hyprland wm";

    gnome.theme = mkOption {
      type = types.enum [
        "minimal"
        "adwaita"
        "catppuccin"
        "floating"
      ];
      default = "minimal";
      description = "Theme preset for the GNOME desktop";
    };

    kde.theme = mkOption {
      type = types.enum [
        "minimal"
        "refract-glass"
      ];
      default = "minimal";
      description = "Theme preset for the KDE Plasma desktop";
    };
  };
}
