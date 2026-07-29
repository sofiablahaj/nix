{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-deckify;
  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.opencl.enable = true;
  hardware.graphics.enable32Bit = true;
}
