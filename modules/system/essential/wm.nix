{ ... }:

{
  imports = [
    ../desktop/tuigreet.nix
    ../desktop/gnome/polkit.nix
  ];
  environment.variables.XDG_DATA_DIRS = "$XDG_DATA_DIRS:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share";
}
