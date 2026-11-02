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
    mpc-qt
    ytmdesktop
    prismlauncher

    # Editing
    kdePackages.kdenlive
    video-trimmer
    tenacity
    rawtherapee
    krita

    # Utilities
    chipass
    localsend
    winePackages.waylandFull
    obsidian
    thunderbird
    mission-center
    transmission_4-qt
    cloudflare-warp
    firefox
    gitnuro
    distrobox
    distroshelf
    qpwgraph
    rustdesk-flutter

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
    qt6Packages.qtstyleplugin-kvantum
    catppuccin-kvantum
    (pkgs.catppuccin-kvantum.override {
      variant = "mocha";
      accent = "mauve";
    })

    # Chat
    equibop
    telegram-desktop

    # Gaming
    retroarch
    libretro-core-info
  ];

  programs = {
    atuin = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
