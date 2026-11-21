{ ... }:

{
  imports = [
    ../../dotfiles/hyprland.nix
  ];
  hjem = {
    clobberByDefault = true;
    users = {
      sofia = {
        enable = true;
        user = "sofia";
        directory = "/home/sofia";
        #files = {
        #};
        xdg.config.files = {
          "fish/config.fish".source = ../../dotfiles/config.fish;
        };
      };
      school = {
        user = "school";
        directory = "/home/school";
      };
      ava = {
        user = "ava";
        directory = "/home/ava";
        enable = false;
      };
    };
  };
}
