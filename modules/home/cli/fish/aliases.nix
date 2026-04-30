{ ... }:

{
  programs.fish.shellAliases = {
    s = "eza";
    h = "nvim";
    nr = "sudo nixos-rebuild switch --flake /home/sofia/nix";
  };
}
