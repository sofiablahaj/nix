{ ... }:

{
  programs.noctalia.enable = true;
  programs.noctalia.systemd.enable = true;
  services.displayManager.noctalia-greeter.enable = true;

  #programs.noctalia-greeter = {
  #  enable = true;
  # Optional: extra flags after `--` on noctalia-greeter-session
  #  greeter-args = "";
  #};
}
