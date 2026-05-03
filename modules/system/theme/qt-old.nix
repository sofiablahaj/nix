{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    darkly
    kdePackages.qt6ct
  ];
  #qt.platformTheme = "qt5ct";
  #home.sessionVariables = {
  #  QT_QPA_PLATFORMTHEME = "darkly";
  #};
  #

  # Taken from https://github.com/olafkfreund/nixos_config/blob/main/home/desktop/theme/qt.nix
  sessionVariables = {
    QT_QPA_PLATFORMTHEME = lib.mkForce "qtct";
    KDE_COLOR_SCHEME = "BreezeDark";
    QT_STYLE_OVERRIDE = lib.mkDefault "darkly";
  };
  #file.".config/kdeglobals" = {
  #  text = ''
  #    ${builtins.readFile "${pkgs.kdePackages.breeze}/share/color-schemes/Noctalia.colors"}
  #  '';
  #};

  qt.qt6ctSettings = {
    Appearance = {
      style = "darkly";
      icon_theme = "Papirus-Dark";
    };
    Fonts = {
      fixed = "\"Adwaita Mono,12\"";
      general = "\"Adwaita Sans,12\"";
    };
  };
}
