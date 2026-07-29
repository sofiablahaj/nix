{ lib, ... }:

with lib;
{
  config = mkMerge [
    (mkIf options.tetoNix.desktop.gnome.enable {
      home-manager.sharedModules = [
        {
          dconf.settings = {
            #"org/gnome/desktop/interface".color-scheme = "prefer-dark";

            "org/gnome/desktop/background".picture-uri = "file:///home/sofia/nix/branding/wallpaper.jpg"; # TODO make this username-neutral
            "org/gnome/desktop/background".picture-uri-dark = "file:///home/sofia/nix/branding/wallpaper.jpg";

            "org/gnome/mutter".experimental-features = [
              "scale-monitor-framebuffer"
              "kms-modifiers"
              "autoclose-xwayland"
              "variable-refresh-rate"
              "xwayland-native-scaling"
            ];

            #"org/gnome/login-screen".logo = "/home/sofia/nix/branding/teto-icon.png"
          };
        }
      ];
    })
  ];
}
