{ ... }:

{
  imports = [
    ../kernel/intel/cachyos.nix
  ];
  hardware.cpu.intel.updateMicrocode = true;
}
