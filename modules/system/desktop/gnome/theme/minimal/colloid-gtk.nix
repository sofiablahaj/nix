{ pkgs, config, ... }:

let
  # Define the theme once here
  gtkTheme = {
    name = "Colloid-Dark";
    package = pkgs.colloid-gtk-theme.override {
      themeVariants = [ "red" ];
      #colorVariants = [ "all" ];
    };
  };
in
{
  home-manager.sharedModules = [
    {
      programs.gnome-shell = {
        enable = true;
        theme = gtkTheme;
      };
      gtk = {
        enable = true;
        theme = gtkTheme;
      };
      gtk.gtk4.theme = gtkTheme;

      dconf.settings = {
        "org/gnome/desktop/interface".gtk-theme = "Colloid-Dark";
        "org/gnome/desktop/interface".accent-color = "red";
        "org/gnome/desktop/interface".clock-show-date = false;
        "org/gnome/desktop/interface".enable-hot-corners = false;
        "org/gnome/shell/extensions/dash-to-panel".dot-style-focused = "DASHES";
        "org/gnome/shell/extensions/dash-to-panel".dot-style-unfocused = "SQUARES";
        "org/gnome/shell/extensions/dash-to-panel".global-border-radius = 3;
        "org/gnome/shell/extensions/dash-to-panel".panel-side-margins = 12;
        "org/gnome/shell/extensions/dash-to-panel".panel-side-padding = 15;
        "org/gnome/shell/extensions/dash-to-panel".panel-top-bottom-margins = 12;
        "org/gnome/shell/extensions/dash-to-panel".panel-top-bottom-padding = 4;
      };
    }
  ];
}
