{ pkgs, ... }:

{
  home-manager.sharedModules = [
    {
      programs.gnome-shell.enable = true;
      programs.gnome-shell.extensions = [
        { package = pkgs.gnomeExtensions.dash-to-panel; }
        { package = pkgs.gnomeExtensions.luminus-desktop; }
        { package = pkgs.gnomeExtensions.blur-my-shell; }
        { package = pkgs.gnomeExtensions.advanced-alttab-window-switcher; }
        { package = pkgs.gnomeExtensions.rounded-corners; }
        { package = pkgs.gnomeExtensions.rounded-window-corners-reborn; }
      ];
    }
  ];
}
