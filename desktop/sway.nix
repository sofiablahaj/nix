{ config, pkgs, inputs, ... }:

{
  imports = [
    ./noctalia.nix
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

      output = {
        "eDP-1" = {
          resolution = "1920x1200";
          scale = "1.25";
        };
      };

      bars = [];

      startup = [
        { command = "noctalia-shell"; }
        { command = "autotiling-rs"; }
      ];

      gaps = {
        inner = 12;
      };
    };
  };
}
