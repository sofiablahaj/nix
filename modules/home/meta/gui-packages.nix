{ pkgs, ... }:

{
  imports = [
    ../apps/foot.nix
    ../apps/helium.nix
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
    zed-editor
    localsend
    kdePackages.dolphin
  ];
}
