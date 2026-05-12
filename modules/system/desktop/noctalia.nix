{
  pkgs,
  inputs,
  ...
}:

{
  home-manager.sharedModules = [
    {
      imports = [
        inputs.noctalia.homeModules.default
      ];

      home.packages = with pkgs; [
        inputs.noctalia.packages.${stdenv.hostPlatform.system}.default
      ];

      programs.noctalia-shell.enable = true;

      programs.noctalia-shell.settings.templates = {
        activeTemplates =
          map
            (id: {
              inherit id;
              enabled = true;
            })
            [
              "foot"
              "gtk"
              "qt"
              "kcolorscheme"
              "sway"
              "steam"
              "discord"
              "btop"
              "zed"
              "yazi"
            ];
      };
    }
  ];
}
