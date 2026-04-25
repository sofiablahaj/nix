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
  ];

  # Hardware
  services.upower.enable = true;
  hardware.bluetooth.enable = true;

  # Authentication
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true; # TODO make this optional if using plasma login manager
  security.sudo-rs.enable = true;

  # Environment
  environment.variables.EDITOR = "nvim";
  environment.variables.XDG_DATA_DIRS = "$XDG_DATA_DIRS:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share";
  environment.variables.NIXOS_OZONE_WL = "1";
  environment.pathsToLink = [
    "/share/applications"
    "/share/xdg-desktop-portal"
  ];

  # Miscellaneous
  programs.fish.enable = true;
  home-manager.backupFileExtension = "hm~";
}
