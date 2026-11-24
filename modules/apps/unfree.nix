{ pkgs, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
      "steam-unwrapped"
      "obsidian"
      "cloudflare-warp"
      "vital"
    ];

  environment.systemPackages = with pkgs; [
  ];
}
