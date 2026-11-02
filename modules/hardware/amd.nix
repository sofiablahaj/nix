{ pkgs, ... }:
{
  hardware.cpu.amd.updateMicrocode = true;
  hardware.amdgpu.opencl.enable = true;

  environment.systemPackages = with pkgs; [
    nvtopPackages.amd
  ];
}
