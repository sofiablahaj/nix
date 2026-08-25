{ pkgs, ... }:

{
  users.mutableUsers = false;

  users.users.root = {
    hashedPassword = "(redacted in git)";
  };
  users.users.sofia = {
    isNormalUser = true;
    hashedPassword = "(redacted in git)";
    description = "Sofia";
    extraGroups = [
      "wheel"
      "kvm"
      "libvirt"
      "input"
      "keys"
    ];
    shell = pkgs.fish;
  };
  users.users.school = {
    isNormalUser = true;
    hashedPassword = "(redacted in git)";
    description = "School";
    extraGroups = [
      "kvm"
      "libvirt"
    ];
    shell = pkgs.fish;
  };
}
