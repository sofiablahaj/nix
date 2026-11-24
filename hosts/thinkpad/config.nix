{ pkgs, inputs, ... }:

{
  networking.hostName = "thinkpad";

  imports = [
    ./hardware.nix
    (inputs.import-tree ../../modules)
    (inputs.import-tree ../../dotfiles)
  ];

  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ]; # Kernel setting to improve battery life in exchange for less performance

  # Before changing this value read the documentation for this option
  stdenv.hostPlatform.system.stateVersion = "26.05";
}
