{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    sassc
    usbutils
    lz4
    unrar-free
    jdk25
    libjxl
    python3
    ffmpeg
  ];
}
