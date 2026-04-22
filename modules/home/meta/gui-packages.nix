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
    video-trimmer
    gradia
    kdePackages.kdenlive
    yt-dlp

    # Utilities
    keepassxc
    localsend
  ];
}
