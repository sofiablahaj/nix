{ ... }:
{
  services.keyd.enable = true;

  environment.etc."keyd/altkeys.conf".text = ''
    [ids]
    0001:0001:09b4e68d
    [main]
    alt = layer(altnav)
    [altnav]
    1 = q
    2 = w
    3 = e
    4 = r
    5 = t
    6 = y
    7 = u
    8 = i
    9 = o
    0 = p
  ''; # Some of my top row keys are broken ;-;
}
