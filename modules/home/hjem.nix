{ ... }:

{
  hjem = {
    clobberByDefault = true;
    users = {
      sofia = {
        #user = "sofia";
        #directory = "/home/sofia";
        files = {

        };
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
      };
    };
  };
}
