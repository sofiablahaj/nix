{
  pkgs,
  flake-inputs,
  import-tree,
  ...
}:

{
  imports = [
    (import-tree ../../modules/home/meta)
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
