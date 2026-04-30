{ pkgs, config, ... }:

{
  #home.packages = with pkgs; [
  #  adw-gtk3
  #];
  #dconf.settings."org/gnome/desktop/interface" = {
  #  gtk-theme = lib.mkDefault "adw-gtk3-dark";
  #};
  gtk = {
    enable = true;
    theme.name = "adw-gtk3";
    theme.package = pkgs.adw-gtk3;
  };
  gtk.gtk4.theme = config.gtk.theme;
}
