{ pkgs, ... }:

{
  home.packages = with pkgs; [
    darkly
    kdePackages.qt6ct
  ];
  #qt.platformTheme = "qt5ct";
  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "darkly";
  };
}
