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
    package-version-server
    cloudflare-warp # UNFREE
    obsidian # UNFREE

    # Media streaming
    mpv
    yt-dlp
    mpc-qt
    #ytmdesktop
    #splayer
  ];
  programs = {
    gpu-screen-recorder.enable = true;
  };
}
