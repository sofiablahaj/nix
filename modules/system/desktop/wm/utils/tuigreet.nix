{ pkgs, lib, ... }:

with lib;
{
  config = mkMerge [
    (mkIf config.tetoNix.loginManager.greetd.enable {
      security.pam.services.greetd.enableGnomeKeyring = true;

      services.greetd = {
        enable = true;
        settings = {
          default_session = {
            command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd sway";
            user = "greeter";
          };
        };
      };
    })
  ];
}
