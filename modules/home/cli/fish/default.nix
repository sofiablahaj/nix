{ ... }:

{
  imports = [
    ./aliases.nix
  ];

  programs.atuin.enable = true;
  programs.atuin.enableFishIntegration = true;

  programs.fish.interactiveShellInit = "
  set -g fish_greeting \"\"
  atuin init fish | source
  ";

}
