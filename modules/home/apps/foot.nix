{ pkgs, ... }:

{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "AdwaitaMono Nerd Font:size=12";
      };
    };
  };
}
