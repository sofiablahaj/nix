# My NixOS config
The NixOS configuration that I use on all of my devices, using [Lix](https://lix.systems/), Flakes, and Home Manager

## Performance
This setup will substantially outperform a standard Linux configuration in heat efficiency, power efficiency, and performance, due to the following tweaks:
- `linux-cachyos-lto` kernels
- `auto-cpufreq-rust`, which is more effective and dynamic than TLP or power-profiles-daemon
- `ananicy-cpp` for better process priority management
Laptop-specific:
- `thermald` enabled
- Enabled `rcu_lazy` option of CachyOS kernels for increased battery life (at the cost of slightly lower performance)

Even if you do not use NixOS I highly recommend these tweaks.

## Using the config
It is best to start with `hosts/generic` and go from there.

- Copy the system's generated `hardware-configuration.nix` into `hosts/generic/hardware.nix`.

- Replace `kernels/linux` with either `kernels/amd/cachyos` or `kernels/intel/cachyos` depending on your CPU

- Import `laptop.nix` for battery and thermal regulation if you are on a laptop 

- Switch from `boot/limine` to `boot/limine-secure` if you are on bare metal. (You will first need to enable Setup Mode in Secure Boot settings of your UEFI)

- Add a desktop, currently the only options are KDE Plasma or Swayfx with Noctalia

- You can copy `users/sofia` but make sure to change it (and its contents) to your preferred username. You will also need to update `users.nix`

### Hardware support

NVIDIA GPUs are not supported, but should be relatively easy to get working using something like [nvidia.nix from koiyakiya](https://codeberg.org/koiya/nix/src/branch/main/modules/system/nvidia.nix).

Intel CPUs are not tested but should work fine.

## My hardware
### Laptop
```
Host: ThinkPad X13 Gen 4 Magnesium
Kernel: Linux-cachyos-lto-zen4
Display: 1920x1200 @ 1.25x in 13", 60 Hz [Built-in]
WM: SwayFX + Noctalia
CPU: AMD Ryzen 7 PRO 7840U x86_64 (16) @ 3.30 GHz
GPU: AMD Radeon 780M Graphics [Integrated]
Memory: 32.00 GiB
Disk (/): 952.87 GiB
Bootloader: Limine (Secure boot enabled)
```
### Desktop PC
```
(not installed yet)
DE: KDE Plasma Wayland
```
