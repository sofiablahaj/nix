{ config, pkgs, inputs, ... }:

{
  imports = [
  #   inputs.dms.homeModules.dank-material-shell
    inputs.noctalia.homeModules.default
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
    nix-output-monitor
    btop
    fd
    autotiling-rs
    inputs.helium.packages.${system}.default
    inputs.noctalia.packages.${system}.default
  ];

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    package = pkgs.swayfx;
    checkConfig = false;
    config = {
      modifier = "Mod4";
      input = {
        "type:touchpad" = {
          dwt = "disabled";
	  tap = "enabled";
	  natural_scroll = "enabled";
	  middle_emulation = "enabled";
	};
      };
      bars = [];
      startup = [
        { command = "noctalia-shell"; }
        { command = "autotiling-rs"; }
      ];
    };
  };

  programs.noctalia-shell = {
    enable = true;
  };

  programs.git = {
    enable = true;
    userName = "sofiablahaj";
    userEmail = "sofiablahaj@proton.me";
  };
  
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "AdwaitaMono Nerd Font:size=12";
      };
    };
  };

  # programs.dank-material-shell = {
  #   enable = true;
  #   enableSystemMonitoring = true;
  #   dgop.package = inputs.dgop.packages.${pkgs.system}.default;
  # };

  programs.fish.shellAliases = {
    n = "nom";
    s = "eza";
    h = "nvim";
    nr = "sudo nixos-rebuild switch";
  };

  xdg.portal.enable = true;
  xdg.portal.extraPortals = [
    pkgs.xdg-desktop-portal-wlr
    pkgs.xdg-desktop-portal-gtk
  ];
  #xdg.portal.config = {
  #  common = {
  #    default = [
  #      "gtk"
  #    ];
  #  };
  #};

  programs.ssh = {
    enable = true;
  };

  home.file.".ssh/id_ed25519" = {
    source = ./secrets/ssh/id_ed25519;
    mode = "0600";
  };

  home.stateVersion = "25.11"; # dont change
}
