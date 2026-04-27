{ pkgs, ... }:

{
  users.mutableUsers = false;

  users.users.root = {
    hashedPassword = ":ratge:";
  };
  users.users.sofia = {
    isNormalUser = true;
    hashedPassword = ":ratge:";
    description = "Sofia";
    extraGroups = [
      "wheel"
      "kvm"
      "libvirt"
      "input"
    ];
    shell = pkgs.fish;
  };
  users.users.school = {
    isNormalUser = true;
    hashedPassword = ":ratge:";
    description = "School";
    extraGroups = [
      "kvm"
      "libvirt"
    ];
    shell = pkgs.fish;
  };
}
