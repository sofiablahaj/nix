{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    #gpu-screen-recorder
    #gpu-screen-recorder-gtk
    #gpu-screen-recorder-ui
    mpv
    yt-dlp
    haruna
    ytmdesktop
    prismlauncher

    # Editing
    kdePackages.kdenlive
    video-trimmer
    tenacity
    rawtherapee
    krita

    # Utilities
    inputs.nixpkgs-master.legacyPackages.${system}.chipass
    localsend
    winePackages.wayland
    sassc
    obsidian
    thunderbird
    retroarch
    mission-center
    transmission_4-qt
    cloudflare-warp
    librewolf
    lz4
    keyd
    gitnuro
    distrobox

    # Programming
    vscodium
    zed-editor
    clang
    clang-tools
    meson
    xwin

    # School
    libreoffice-qt
    qalculate-gtk
    premake5
    foliate

    # Visual
    darkly

    # Chat
    equibop
    telegram-desktop
  ];
}
