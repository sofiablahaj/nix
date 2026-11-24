{ pkgs, lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "obsidian"
      "cloudflare-warp"
      "vital"
    ];

  environment.systemPackages = with pkgs; [
    cloudflare-warp
    obsidian
    vital
  ];
}
