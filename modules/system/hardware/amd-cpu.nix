{ ... }:

{
  imports = [
    ../kernel/amd/cachyos.nix
  ];
  hardware.cpu.amd.updateMicrocode = true;

  hardware.amdgpu.opencl.enable = true;

  # boot.kernelParams = [ "amd_pstate=active" ];

  # boot.initrd.availableKernelModules = [
  #   "nvme"
  #   "xhci_pci"
  #   "ahci"
  #   "usbhid"
  #   "sd_mod"
  # ];
  # boot.kernelModules = [
  #   "kvm-amd"
  #   "msr"
  # ];
}
