{ pkgs, ... }:

{
  services.dbus.apparmor = "enabled";
  security.apparmor.enable = true;
  security.apparmor.packages = [ pkgs.apparmor-profiles ]; # TODO fix
}
