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
    obsidian
    thunderbird
    mission-center
    transmission_4-qt
    cloudflare-warp
    librewolf
    gitnuro
    distrobox
    qpwgraph

    # Programming
    inputs.nixpkgs-unstable.legacyPackages.${system}.vscodium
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

    # Gaming
    retroarch
    libretro-core-info
  ];
}
