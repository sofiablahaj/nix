{ pkgs, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "obsidian"
      "cloudflare-warp"
      "steam"
      "steam-unwrapped"
      "vital"
    ];

  environment.systemPackages = with pkgs; [
    cloudflare-warp
    obsidian
    vital
  ];
}
