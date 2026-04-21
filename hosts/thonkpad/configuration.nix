# Thinkpad laptop
{ ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware-configuration.nix
    ./packages.nix # Machine-specific system-level packages

    # Core system
    ../../modules/system/boot/limine-secure.nix
    ../../modules/system/kernel/cachyos-rcu-lazy.nix
    ../../modules/system/amd.nix

    # Desktop environment
    ../../modules/system/displaymgr/tuigreet.nix
    ../../modules/system/essential.nix # Miscellaneous configs

    # System utilities
    ../../modules/system/thermals.nix # Laptop performance management
    ../../modules/system/networking/iwd-sysd.nix
    ../../modules/system/fonts.nix
    ../../modules/system/global-packages.nix # System-level packages for all machines
  ];

  networking.hostName = "thonkpad"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
