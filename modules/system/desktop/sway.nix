{
  pkgs,
  ...
}:

{
  imports = [
    ./wm/wm.nix

    ./noctalia.nix
  ];

  home-manager.sharedModules = [
    {
      home.packages = with pkgs; [
        # Sway utilities
        autotiling-rs
        fuzzel

        # Screenshotting
        grim
        slurp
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

          #keybindings = let
          #  modifier = "Mod4";
          #  in {
          #    "${modifier}+Return" = "exec foot";
          #    "${modifier}+d" = "exec fuzzel";
          #    "Print" = "exec grim";
          #  };

          bars = [ ];

          startup = [
            { command = "noctalia-shell"; }
            { command = "autotiling-rs"; }
          ];

          gaps = {
            inner = 12;
          };
        };
        extraConfig = ''
          blur enable
          blur_passes 2
          blur_radius 10
          corner_radius 16
          gaps inner 16
          layer_effects "noctalia-bar-content-eDP-1" {
              blur enable;
              blur_xray enable;
              blur_ignore_transparent enable;
              blur_passes 2
              blur_radius 10
          }
          default_border pixel 5 # Hide titlebar
        '';
      };
    }
  ];
}
