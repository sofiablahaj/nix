{ pkgs, ... }:

{
  hardware.cpu.amd.updateMicrocode = true;

  boot.kernelParams = [ "amd_pstate=active" ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usbhid"
    "sd_mod"
  ];
  boot.kernelModules = [
    "kvm-amd"
    "msr"
  ];

  services.upower.enable = true;
}
