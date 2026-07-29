# Thinkpad laptop
{ import-tree, ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware.nix
    ./disko.nix
    ./packages.nix # Machine-specific system-level packages

    # Core system
    ../../modules/system/boot/limine.nix

    ../../modules/system/hardware/amd-cpu.nix
    ../../modules/system/hardware/amd-gpu.nix
    ../../modules/system/hardware/laptop.nix # thermald and rcu_lazy

    # Desktop environment
    #(import-tree ../../modules/system/desktop/gnome) # Causes infinite recursion even if i delete default.nix
    ../../modules/system/desktop/options.nix
    ../../modules/system/desktop/sway.nix

    # System utilities
    ../../modules/system/essential/default.nix # Miscellaneous configs
  ];

  networking.hostName = "thonkpad"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

  # Enable legacy graphics for wine and steam
  hardware.graphics.enable32Bit = true;

  tetoNix.desktop.sway.enable = true;
}
