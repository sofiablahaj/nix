{ pkgs, ... }:

{
  imports = [
    ./extensions.nix
    ./gdm.nix
    ./polkit.nix
    ./shell.nix
    ./extensions.nix
    ./dconf.nix
    ./ptyxis.nix
  ];

  home-manager.sharedModules = [
    {
      programs.gnome-shell = {
        theme = {
          name = "Colloid-Dark";
          package = pkgs.colloid-gtk-theme;
        };
      };
      home.packages = with pkgs; [
        dconf-editor
        dconf2nix
      ];
    }
  ];

}
