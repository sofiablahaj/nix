{ ... }:

{
  services.thermald = {
    enable = true;
    #extraOptions = [
    #  "--ignore-cpuid-check"
    #];
  };
  boot.kernelParams = [ "rcutree.enable_rcu_lazy=1" ]; # Kernel setting to improve battery life in exchange for less performance
  #powerManagement.powertop.enable = true; # Powertop auto-tune
}
