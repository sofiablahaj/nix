{ pkgs, ... }:

{
  imports = [
    ../apps/foot.nix
    ../apps/helium.nix
    ../apps/zed.nix
  ];

  home.packages = with pkgs; [
    # Multimedia
    gpu-screen-recorder
    gpu-screen-recorder-gtk
    mpv
    video-trimmer
    gradia

    # Utilities
    keepassxc
    localsend
    kdePackages.dolphin
  ];
}
