{
  config,
  pkgs,
  inputs,
  ...
}:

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
          "alacritty"
          "gtk"
          "qt"
          "kcolorscheme"
          "niri"
          "steam"
          "discord"
          "btop"
          "zed"
          "yazi"
          "spicetify"
        ];
  };
}
