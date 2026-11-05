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

  # Miscellaneous
  programs.fish.enable = true;
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };
  #environment.etc."nixos".source = /home/sofia/nix;
}
