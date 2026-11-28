{ inputs, ... }:

{
  environment.systemPackages = [
    inputs.material-decoration.packages.x86_64-linux.material-decoration
  ];
}
