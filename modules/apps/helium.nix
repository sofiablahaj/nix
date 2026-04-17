{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:
{
  programs.chromium = {
    enable = true;
    package = inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default;

    extensions = [
      {
        id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; # Dark Reader
        updateUrl = "https://clients2.google.com/service/update2/crx";
      }
    ];

    # commandLineArgs = ''
    #   --force-webapp-install-list='${
    #     builtins.toJSON [
    #       {
    #         custom_name = "Youtube";
    #         create_desktop_shortcut = true;
    #         default_launch_container = "window";
    #         url = "https://youtube.com";
    #       }
    #     ]
    #   }'
    # '';
  };
}
