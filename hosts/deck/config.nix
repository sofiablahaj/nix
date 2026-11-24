{ pkgs, inputs, ... }:

{
  imports = [
    ./hardware.nix
    (inputs.import-tree ../../modules-deck)
  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-deckify;
  boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ]; # Kernel setting to improve battery life in exchange for less performance

  networking.hostName = "deck";

  # Before changing this value read the documentation for this option
  system.stateVersion = "26.05";
}
