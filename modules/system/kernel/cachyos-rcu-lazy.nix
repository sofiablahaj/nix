{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
  boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ]; # Kernel setting to improve battery life in exchange for less performance
}
