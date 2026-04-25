{ ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware.nix
    ./disko.nix

    # Core system
    ../../modules/system/boot/limine.nix

    # System utilities
    ../../modules/system/essential/default.nix # Miscellaneous configs

    # Display manager
    ../../modules/system/displaymgr/tuigreet.nix
  ];

  networking.hostName = "nixos"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
