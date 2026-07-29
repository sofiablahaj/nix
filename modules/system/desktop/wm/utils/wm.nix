{ pkgs, lib, ... }:

with lib;
{
  options.tetoNix.wm.enable = mkEnableOption "Enable support for standalone WMs";

  config = mkMerge [
    (mkIf config.tetoNix.wm.enable {
      tetoNix.gnome.polkit.enable = true;
      tetoNix.loginManager.greetd.enable = true;
      tetoNix.app.thunar.enable = true;
      tetoNix.app.foot.enable = true;

      # Show flatpaks in the menu
      environment.variables.XDG_DATA_DIRS = "$XDG_DATA_DIRS:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share";

      environment.systemPackages = with pkgs; [
        wlr-randr
        swaylock
        swayidle
        hyprpicker
        wlsunset
      ];
    })
  ];
}
