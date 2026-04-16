{ config, pkgs, inputs, ... }:

{
  imports = [
    (import ./noctalia.nix {inherit config pkgs;})
  ];

  home.packages = with pkgs; [
    autotiling-rs
    satty
  ];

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

