# TetoNix
The NixOS configuration that I use on all of my devices, using Impermanence, [Lix](https://lix.systems/), Flakes, and Home Manager

(Not fully complete yet, but usable)

# Advantages
## ⚡️ Performance
This setup will substantially outperform a standard Linux configuration in heat efficiency, power efficiency, and performance, due to the following tweaks:
- `linux-cachyos-lto` kernels
- `auto-cpufreq-rust`, which is more effective and dynamic than TLP or power-profiles-daemon
- `ananicy-cpp` for better process priority management

Laptop-specific:
- `thermald` enabled
- Enabled `rcu_lazy` option of CachyOS kernels for increased battery life (at the cost of slightly lower performance)

## 🛡️ Security
- Apparmor
- Secure boot
- Firewalld with nftables backend
- LUKS encryption with TPM auto-unlock and optional [resistance to this vulnerability](https://oddlama.org/blog/bypassing-disk-encryption-with-tpm2-unlock/) (wip)
- Boot partition is unmounted during daily use
- It is almost impossible for malware to establish persistance thanks to Impermanence and non-persisted xdg autostart

## ✨ Aesthetics
insert screenshots here

Desktops:
- KDE Plasma (WIP)
- Gnome
- swayfx
- bwm
- mangowm
- hyprland (WIP)
- Noctalia Shell

## 💨 Preservation
- Fully impermanent root `/` that is wiped on reboot
- Any state to be kept must be explicitly declared (eg. remembered wifi networks)
- Apparmor profile to restrict writes to protected directories like /usr

## 🛜 Networking
Uses iwd instead of NetworkManager, which can establish a connection orders of magnetude faster. My `iwd-sysd.nix` has everything you need to replace NetworkManager, such as auto-connect and DHCP

[Why I don't like NetworkManager](https://dawn-winery.github.io/dwb/dwb/networkmanager/linux/2026/04/17/Complaining-about-NetworkManager.html)

# My hardware
## Laptop
```
Host: ThinkPad X13 Gen 4 Magnesium
Display: 1920x1200 @ 1.25x in 13", 60 Hz [Built-in]
CPU: AMD Ryzen 7 PRO 7840U x86_64 (16) @ 3.30 GHz
GPU: AMD Radeon 780M Graphics [Integrated]
Memory: 32.00 GiB
Disk (/): 952.87 GiB (1 Tb)
WM: SwayFX + Noctalia
```
## Desktop PC
```
Display (Odyssey G5): 2560x1440 in 32", 180 Hz [External]
CPU: AMD Ryzen 7 7800X3D (16) @ 5.05 GHz
GPU 1: AMD Radeon RX 9070 XT [Discrete]
GPU 2: AMD Raphael [Integrated]
Memory: 32GiB
Disk: 1.82 TiB (2 Tb)
Motherboard: ASUS ROG Strix B650 Gaming Wifi
DE: KDE Plasma Wayland
```

# Future plans
- Use flake-parts

I learned Nix using this amazing guide: https://nixos-and-flakes.thiscute.world/nixos-with-flakes/
