{ pkgs, ... }:

{
  hardware.logitech.wireless.enable = true;
  environment.systemPackages = [
    pkgs.logitech-udev-rules
    pkgs.solaar
  ];
}
