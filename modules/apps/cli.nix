{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # *fetch
    hyfetch
    fastfetch
    macchina

    # CLI utilities
    tealdeer
    xz
    unzip
    p7zip
    ripgrep
    eza
    fzf
    fd
    jq
    aria2
    bubblewrap
    gcc
    git
    neovim
    fish
    bat
    zellij
    sshfs

    # Nix
    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd
    devenv
    nix-init

    # TUIs
    bluetui
    yazi
    impala
    btop
  ];
  programs = {
    atuin = {
      enable = true;
      enableFishIntegration = true;
    };
    nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";
      flake = "../";
    };
  };
}
