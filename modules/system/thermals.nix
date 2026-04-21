# Mainly useful on laptops
{ pkgs, ... }:

{
  services.auto-cpufreq.enable = true;
  services.thermald.enable = true;
}
