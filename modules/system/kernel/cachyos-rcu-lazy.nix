{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
  boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ];
}
