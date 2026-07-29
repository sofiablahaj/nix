{ ... }:

{
  imports = [
    ../impermanence/default.nix
    ../locale/english.nix
    ../networking/iwd-sysd.nix
    ../security/default.nix

    ./performance.nix
    ./virtualisation.nix
    ./lix.nix
    ./fonts.nix
    ./global-packages.nix
    ./zswap.nix
  ];

  # Hardware
  services.upower.enable = true;
  hardware.bluetooth.enable = true;

  # Authentication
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
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  environment.etc."nixos".source = /home/sofia/nix;
}
