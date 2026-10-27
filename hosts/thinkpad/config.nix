{ pkgs, inputs, ... }:

{
  imports = [
    ./hardware.nix
    (inputs.import-tree ../../modules)
  ];

  #services.thermald = {
  #  enable = true;
  #extraOptions = [
  #  "--ignore-cpuid-check"
  #];
  #};

  #boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  #boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ]; # Kernel setting to improve battery life in exchange for less performance

  networking.hostName = "thinkpad"; # Define your hostname.

  # Before changing this value read the documentation for this option
  system.stateVersion = "26.05";

}
