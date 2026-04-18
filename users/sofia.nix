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
  ];

  home.username = "sofia";
  home.homeDirectory = "/home/sofia";

  home.packages = with pkgs; [
    hyfetch
    fastfetch
    macchina
    xz
    p7zip
    ripgrep
    eza
    fzf
    aria2
    zed-editor
    localsend
    ollama-rocm

    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd

    btop
    fd
    keepassxc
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
