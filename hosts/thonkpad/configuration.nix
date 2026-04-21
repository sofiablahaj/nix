# Thinkpad laptop
{ ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware.nix
    ./packages.nix # Machine-specific system-level packages

    # Core system
    ../../modules/system/boot/limine-secure.nix
    ../../modules/system/kernel/amd/cachyos.nix
    ../../modules/system/hardware/amd-cpu.nix
    ../../modules/system/hardware/amd-gpu.nix
    ../../modules/system/hardware/laptop.nix # thermald and rcu_lazy

    # Desktop environment
    ../../modules/system/displaymgr/tuigreet.nix
    ../../modules/system/essential.nix # Miscellaneous configs

    # System utilities
    ../../modules/system/networking/iwd-sysd.nix
    ../../modules/system/fonts.nix
    ../../modules/system/global-packages.nix # System-level packages for all machines
  ];

  networking.hostName = "thonkpad"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
