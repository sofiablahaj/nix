{
  pkgs,
  flake-inputs,
  ...
}:

{
  imports = [
    flake-inputs.mangowm.nixosModules.mango
    ./noctalia.nix

    ../theme/qt.nix
    ../theme/gtk.nix
  ];

  home.packages = with pkgs; [
    # Mangowc utilities
    fuzzel

    # Screenshotting
    grim
    slurp
    satty
  ];

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-wlr
    pkgs.xdg-desktop-portal-gtk
  ];
  #xdg.portal.config = {
  #  common = {
  #    default = [
  #      "gtk"
  #    ];
  #  };
  #};

  programs.mango.enable = true;
}
