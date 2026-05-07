{
  pkgs,
  flake-inputs,
  import-tree,
  ...
}:

{
  imports = [
    # (import-tree ../../modules/home/meta) # Causes infinite recursion no matter what
    ../../modules/home/meta/cli-packages.nix
    ../../modules/home/meta/gui-packages.nix
    ../../modules/home/meta/flatpaks.nix
    ../../modules/home/meta/gaming.nix
  ];

  home.username = "sofia";
  home.homeDirectory = "/home/sofia";

  programs.git = {
    enable = true;
    settings.user.name = "sofiablahaj";
    settings.user.email = "sofiablahaj@proton.me";
  };

  programs.ssh = {
    enable = true;
  };
  services.ssh-agent.enable = true;

  home.stateVersion = "25.11"; # dont change
}
