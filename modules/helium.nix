{ config, pkgs, inputs, ... }:

{
  #home.packages = with pkgs; [
  #  inputs.helium.packages.${stdenv.hostPlatform.system}.default
  #];

  programs.chromium = {
    enable = true;
    package = home.packages.inputs.helium.packages.$(stdenv.hostPlatform.system).default;
    extensions = [
      "eimadpbcbfnmbkopoojfekhnkhdbieeh;https://clients2.google.com/service/update2/crx" # dark reader
    ];
    extraOpts = {
      "WebAppInstallForceList" = [
        {
          "custom_name" = "Youtube";
          "create_desktop_shortcut" = false;
          "default_launch_container" = "window";
          "url" = "https://youtube.com";
        }
      ];
    };
  };
}

