{ pkgs, ... }:

{
  imports = [
    ../apps/foot.nix
    ../apps/helium.nix
    ../apps/zed.nix
    ../apps/thunar.nix
    ../apps/discord.nix
  ];

  home.packages = with pkgs; [
    # Multimedia
    gpu-screen-recorder
    gpu-screen-recorder-gtk
    mpv
    gradia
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
  ];
}
