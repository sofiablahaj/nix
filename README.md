# My NixOS config
The NixOS configuration that I use on my devices, using flakes (and soon hjem).

An extremely simple and easy to maintain setup using just import-tree.

# Advantages
## ⚡️ Performance
This setup will substantially outperform a standard Linux configuration in heat efficiency, power efficiency, and performance, due to the following tweaks:
- `linux-cachyos-lto-zen4` kernel
- `power-profiles-daemon` [(why?)](https://gitlab.freedesktop.org/upower/power-profiles-daemon#why-not)
- `ananicy-cpp` for better process priority management
- Enabled `rcu_lazy` option of CachyOS kernels for increased battery life (at the cost of slightly lower performance)

## 🛜 Networking
Uses iwd with systemd instead of NetworkManager, which can establish a connection orders of magnetude faster. My configuration has everything you need to replace NetworkManager:
- Auto-connect
- DHCP
- Graphical widget (iwqt)
- TUI (impala)

[Why I don't like NetworkManager](https://dawn-winery.github.io/dwb/dwb/networkmanager/linux/2026/04/17/Complaining-about-NetworkManager.html)

## 🏡 Simple
No complex flake frameworks, no Home Manager, just a small, easy-to-maintain config

### More about ths branch

I bit off more than I could chew with the original branch of my NixOS config. Modules for every little thing, multiple different layouts for multiple gtk themes for multiple desktop environments, preservation, disko, etc. I just don't have the motivation to make such a huge all-encompassing config when all I really need is a config that just suits my own needs. The latest commit probably doesn't even build because I was halfway through many major changes.

I learned Nix using this amazing guide: https://nixos-and-flakes.thiscute.world/nixos-with-flakes/

(No AI was used for the readme I just like emojis)
