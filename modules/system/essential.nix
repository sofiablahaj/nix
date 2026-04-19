{ pkgs, ... }:

{
  imports = [
    ./locale/english.nix
  ];

  # Hardware
  services.upower.enable = true;
  hardware.bluetooth.enable = true;

  # Authentication
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  #security.sudo.package = pkgs.sudo-rs;
  security.sudo-rs.enable = true;

  # Environment
  environment.variables.EDITOR = "nvim";
  environment.variables.NIXOS_OZONE_WL = "1";
  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  # Miscellaneous
  programs.fish.enable = true;
  home-manager.backupFileExtension = "hm~";

  # Nix package manager
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.package = pkgs.lixPackageSets.stable.lix;
}
