{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    gpu-screen-recorder
    gpu-screen-recorder-gtk
    mpv
    yt-dlp

    # Editing
    kdePackages.kdenlive
    video-trimmer
    tenacity
    rawtherapee

    # Utilities
    keepassxc
    localsend
    virt-manager
    winePackages.wayland
  ];
}
