{ inputs, ... }:

{
  environment.systemPackages = [
    inputs.iwqt.packages.x86_64-linux.iwqt
  ];

  /*
  systemd.services.iwqt-autostart = {
    enable = true;
    after = [ "graphical.target" ];
    wantedBy = [ "default.target" ];
    description = "iwqt applet auto-start";
    serviceConfig = {
      Type = "simple";
      ExecStart = "/run/current-system/sw/bin/iwqt";
    };
  };
  */
}
