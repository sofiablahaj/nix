{ pkgs, ... }:

{
  imports = [
    ./extensions.nix
    ./gdm.nix
    ./shell.nix
    ./dconf.nix
    ./ptyxis.nix

    ./theme/minimal/colloid-gtk.nix
  ];

  home-manager.sharedModules = [
    {
      home.packages = with pkgs; [
        dconf-editor
        dconf2nix
      ];
    }
  ];

}
