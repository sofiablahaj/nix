{ pkgs, ... }:

{
  imports = [
    ../apps/ollama.nix
  ];
  home.packages = with pkgs; [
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

    # Common utilities
    python3
    ffmpeg
    ollama-rocm

    # Nix
    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd

    # TUIs
    bluetui
    yazi
    impala
    btop
  ];
}
