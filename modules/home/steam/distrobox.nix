{ ... }:

{
  programs.distrobox = {
    enable = true;
    containers = {
      steam = {
        additional_packages = "gamescope cage steam";
        entry = true;
        image = "debian:latest";
        home = "/home/sofia/containers/steam";
      };
    };
  };
}
