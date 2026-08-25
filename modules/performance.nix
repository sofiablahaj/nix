{ pkgs, ... }:

{
  # auto-cpufreq-rust
  services.power-profiles-daemon.enable = false;
  services.auto-cpufreq.enable = true;

  services.ananicy = {
    enable = true;
    package = pkgs.ananicy-cpp;
    rulesProvider = pkgs.ananicy-rules-cachyos;
  };
}
