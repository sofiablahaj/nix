{ lib, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "obsidian"
      "cloudflare-warp"
      "steam"
      "steam-unwrapped"
    ];
}
