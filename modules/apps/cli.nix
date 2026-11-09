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

    # Common utilities
    python3
    ffmpeg
    ollama-rocm
    popsicle
    sshfs
    package-version-server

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
}
