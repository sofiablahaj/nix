{ inputs, ... }:

{
  imports = [
    ../../modules/apps/cli.nix
    ../../modules/features/essential.nix
    (inputs.import-tree ../../modules/home)
    (inputs.import-tree ../../dotfiles)
  ];

  # Before changing this value read the documentation for this option
  system.stateVersion = "26.05";
}
