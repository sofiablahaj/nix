{ ... }:

{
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

  # Nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Miscellaneous
  programs.fish.enable = true;
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  #environment.etc."nixos".source = /home/sofia/nix;
}
