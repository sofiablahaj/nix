{ lib, config, ... }:

with lib;
let
  cfg = config.tetoNix.networking;
in
{
  options.tetoNix.networking = {
    backend = mkOption {
      type = types.enum [
        "iwd-systemd"
        "iwd-dnscrypt"
        "wpasup-systemd"
      ];
      default = "iwd-systemd";
      description = "Which networking stack to use.";
    };
  };
}
