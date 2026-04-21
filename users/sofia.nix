{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../modules/desktop/sway.nix
    ../modules/apps/helium.nix
    ../modules/apps/ollama.nix
    ../modules/apps/discord.nix
  ];

  home.username = "sofia";
  home.homeDirectory = "/home/sofia";

  home.packages = with pkgs; [
    hyfetch
    fastfetch
    macchina
    tealdeer
    xz
    unzip
    p7zip
    ripgrep
    eza
    fzf
    jq
    python3
    aria2
    zed-editor
    localsend
    gpu-screen-recorder
    gpu-screen-recorder-gtk
    ollama-rocm
    mpv
    video-trimmer
    ffmpeg
    gradia
    telegram-desktop

    prismlauncher

    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd

    btop
    fd
    keepassxc

    kdePackages.dolphin

    bluetui
    yazi
    impala
  ];

  programs.git = {
    enable = true;
    settings.user.name = "sofiablahaj";
    settings.user.email = "sofiablahaj@proton.me";
  };

  programs.fish.shellAliases = {
    n = "nom";
    s = "eza";
    h = "nvim";
    nr = "sudo nixos-rebuild switch";
  };

  programs.ssh = {
    enable = true;
  };

  home.stateVersion = "25.11"; # dont change
}
