{ pkgs, ... }:

{
  users.mutableUsers = false;

  users.users.root = {
    hashedPasswordFile = "/home/sofia/.nix-secrets/root.password";
  };
  users.users.sofia = {
    isNormalUser = true;
    hashedPasswordFile = "/home/sofia/.nix-secrets/sofia.password";
    description = "Sofia";
    extraGroups = [
      "wheel"
      "kvm"
      "libvirt"
      "input"
      "keys"
      #"podman"
    ];
    shell = pkgs.fish;
  };
  users.users.school = {
    isNormalUser = true;
    hashedPasswordFile = "/home/sofia/.nix-secrets/school.password";
    description = "School";
    extraGroups = [
      "kvm"
      "libvirt"
    ];
    shell = pkgs.fish;
  };
  users.users.ava = {
    isNormalUser = true;
    hashedPasswordFile = "/home/sofia/.nix-secrets/ava.password";
    description = "Ava";
    extraGroups = [ ];
    shell = pkgs.fish;
  };
}
