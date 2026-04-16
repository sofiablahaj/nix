{ pkgs, ... }:

{
  users.users.sofia = {
    isNormalUser = true;
    description = "Sofia";
    extraGroups = [ "wheel" "kvm" "libvirt" "input" ];
    shell = pkgs.fish;
  };
  users.users.school = {
    isNormalUser = true;
    description = "School";
    extraGroups = [ "kvm" "libvirt" ];
    shell = pkgs.fish;
  };
}
