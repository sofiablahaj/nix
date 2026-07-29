{ pkgs, ... }:

{
  home-manager.sharedModules = [
    {
      home.packages = with pkgs; [
        dconf-editor
        dconf2nix
      ];
    }
  ];
}
