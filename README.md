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
- Apparmor enabled
- Secure boot enabled
- Firewalld enabled
- LUKS encryption with TPM auto-unlock (wip)

## ✨ Aesthetics
Includes both a highly customised Swayfx + Noctalia config with visual effects comparable to hyprland, and a highly customised KDE Plasma config with better icon and widget themes*

(*Theming and KDE support not finished yet)

## 💨 Impermanence
- Fully impermanent root `/` that is wiped on reboot
- Any state to be kept must be explicitly declared (eg. remembered wifi networks)
- 0 state drift (even compared to Fedora Atomic Desktops which can still have drift in places like .config)

## 🛜 Networking
Uses iwd instead of NetworkManager, which can establish a connection orders of magnetude faster. My `iwd-sysd.nix` has everything you need to replace NetworkManager, such as auto-connect and DHCP

[Why I don't like NetworkManager](https://dawn-winery.github.io/dwb/dwb/networkmanager/linux/2026/04/17/Complaining-about-NetworkManager.html)

# Using the config
1. [Download NixOS](https://channels.nixos.org/nixos-25.11/latest-nixos-minimal-x86_64-linux.iso) and flash it to a USB (using [Popsicle](https://github.com/pop-os/popsicle) is recommended)
2. Boot into the USB
3. `curl https://gitlab.com/sofiablahaj/nix/-/raw/main/install.bash | bash`
4. In the script, select "Custom" when it asks your machine, the other presets are only for my specific hardware!

Optional: After installation you should replace `limine.nix` with `limine-secure.nix` in `/etc/nixos/hosts/nixos/configuration.nix`. Note that you must enable Setup Mode in your UEFI settings for Secure Boot before doing this.

(WARNING: INSTALL SCRIPT IS WIP AND UNTESTED CURRENTLY)

Note that this config does come with unfree software, such as Steam or RustDesk's libsciter dependency

## 🖥️ Hardware support

- AMD Ryzen CPUs: Supported and working
- Intel CPUs: Supported, untested
- AMD GPUs: Supported and working
- NVIDIA GPUs: Might work, untested
> Note that NVIDIA is generally terrible with compatibility and some included software like Waydroid will not work
- Apple Silicon or other arm64 devices: Unsupported
- Non-linux hosts such as nix-darwin: Unsupported

# My hardware
## Laptop
```
sofia@thonkpad

Host: ThinkPad X13 Gen 4 Magnesium
Display: 1920x1200 @ 1.25x in 13", 60 Hz [Built-in]
WM: SwayFX + Noctalia
CPU: AMD Ryzen 7 PRO 7840U x86_64 (16) @ 3.30 GHz
GPU: AMD Radeon 780M Graphics [Integrated]
Memory: 32.00 GiB
Disk (/): 952.87 GiB
```
## Desktop PC
```
(not installed yet)
DE: KDE Plasma Wayland
```

# Future plans
- Use flake-parts and import-tree to create a Dendritic setup
- Add GNOME and Deepin support

I learned Nix using this amazing guide: https://nixos-and-flakes.thiscute.world/nixos-with-flakes/
