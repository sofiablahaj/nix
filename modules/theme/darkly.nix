{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    darkly
  ];
  #qt.style = "plasma";
}
