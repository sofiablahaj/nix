{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Internet
    firefox
    localsend
    mission-center
    transmission_4-qt

    # Misc
    chipass
    winePackages.waylandFull
    distrobox
    distroshelf
    qpwgraph
    rustdesk-flutter
    qdirstat
    ollama-rocm
    popsicle
    sshfs
    package-version-server
    cloudflare-warp # UNFREE
    obsidian # UNFREE

    # Media streaming
    #gpu-screen-recorder
    #gpu-screen-recorder-gtk
    #gpu-screen-recorder-ui
    mpv
    yt-dlp
    mpc-qt
    #ytmdesktop
    #splayer
  ];
}
