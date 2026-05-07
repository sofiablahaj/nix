{ ... }:

{
  home-manager.sharedModules = [
    {
      dconf.settings = {
        #"org/gnome/desktop/interface".color-scheme = "prefer-dark";

        "org/gnome/desktop/background".picture-uri = "/home/sofia/nix/branding/wallpaper.jpg"; # TODO make this username-neutral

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

}
