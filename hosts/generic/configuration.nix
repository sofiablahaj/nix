# Generic host for use in VMs
{ ... }:

{
  imports = [
    # Machine-specific configuration
    ./hardware.nix

    # Core system
    ../../modules/system/boot/limine.nix

    ../../modules/system/hardware/amd-cpu.nix
    ../../modules/system/hardware/amd-gpu.nix

    # Display manager
    ../../modules/system/displaymgr/plasmalm.nix

    # System utilities
    ../../modules/system/essential/default.nix # Miscellaneous configs
  ];

  networking.hostName = "nixos"; # Define your hostname.

  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
