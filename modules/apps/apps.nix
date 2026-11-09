{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Multimedia
    #gpu-screen-recorder
    #gpu-screen-recorder-gtk
    #gpu-screen-recorder-ui
    mpv
    yt-dlp
    mpc-qt
    #ytmdesktop
    prismlauncher

    # Editing
    kdePackages.kdenlive
    video-trimmer
    rawtherapee
    krita
    tenacity
    openutau

    # Utilities
    chipass
    localsend
    winePackages.waylandFull
    thunderbird
    mission-center
    transmission_4-qt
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
