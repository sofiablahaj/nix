{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ../desktop/sway.nix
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

    nix-output-monitor
    nixfmt-tree
    nixfmt
    nil
    nixd

    btop
    fd
    keepassxc
    inputs.helium.packages.${stdenv.hostPlatform.system}.default
  ];

  programs.git = {
    enable = true;
    settings.user.name = "sofiablahaj";
    settings.user.email = "sofiablahaj@proton.me";
  };

  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "AdwaitaMono Nerd Font:size=12";
      };
    };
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
