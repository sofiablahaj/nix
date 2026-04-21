{ pkgs, ... }:

{
  services.auto-cpufreq.enable = true;
  services.ananicy = {
    enabled = true;
    package = "ananicy-cpp";
    rulesProvider = "ananicy-cpp";
  };
  environment.systemPackages = [
    pkgs.ananicy-rules-cachyos
  ];
}
