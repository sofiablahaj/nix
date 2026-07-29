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

      programs.noctalia-shell = {
        settings = {
          bar = {
            density = "comfortable";
            position = "top";
            showCapsule = false;
            widgets = {
              left = [
                {
                  id = "ControlCenter";
                  useDistroLogo = true;
                }
                {
                  id = "Network";
                }
                {
                  id = "Bluetooth";
                }
              ];
              center = [
                {
                  hideUnoccupied = false;
                  id = "Workspace";
                  labelMode = "none";
                }
              ];
              right = [
                {
                  alwaysShowPercentage = false;
                  id = "Battery";
                  warningThreshold = 30;
                }
                {
                  formatHorizontal = "HH:mm";
                  formatVertical = "HH mm";
                  id = "Clock";
                  useMonospacedFont = true;
                  usePrimaryColor = true;
                }
              ];
            };
          };
          colorSchemes.predefinedScheme = "M3-Vibrant";
          general = {
            avatarImage = "/home/sofia/.face";
            radiusRatio = 0.2;
          };

          # this may also be a string or a path to a JSON file.
          templates = {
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
        };
      };
    }
  ];
}
