{ pkgs, ... }:

{
  imports = [
    ../cli/ollama.nix
    ../cli/fish.nix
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
    popsicle

    # Nix
    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd
    devenv

    # TUIs
    bluetui
    yazi
    impala
    btop
  ];
}
