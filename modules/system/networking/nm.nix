{ ... }:

{
  networking.networkmanager.enable = true;
  #users.users.sofia.extraGroups = [ "networkmanager" ];
}
