# Thinkpad laptop
{ ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware.nix
    ./disko.nix
    ./packages.nix # Machine-specific system-level packages

    # Core system
    ../../modules/system/boot/limine-secure.nix

    ../../modules/system/hardware/amd-cpu.nix
    ../../modules/system/hardware/amd-gpu.nix
    ../../modules/system/hardware/laptop.nix # thermald and rcu_lazy

    # Display manager
    ../../modules/system/displaymgr/tuigreet.nix

    # System utilities
    ../../modules/system/essential/default.nix # Miscellaneous configs
    #../../modules/home/apps/steam.nix # TODO make this user-level instead of systemwide
  ];

  networking.hostName = "thonkpad"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  # Enable legacy graphics for wine and steam
  hardware.graphics.enable32Bit = true;
}
