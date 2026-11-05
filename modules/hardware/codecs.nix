{ pkgs, ... }:

{
  hardware.graphics.extraPackages = with pkgs; [
    mesa
    libva
    libvdpau
    libva-vdpau-driver
    x265
  ];
}
