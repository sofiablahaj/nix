{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    sassc
    usbutils
    lz4
    jdk25
  ];
}
