# My NixOS config
The NixOS configuration that I use on all of my devices, using Flakes and Home Manager
### Laptop
```
Host: ThinkPad X13 Gen 4 Magnesium
Kernel: Linux-cachyos-lto-zen4
Shell: fish
Display: 1920x1200 @ 1.25x in 13", 60 Hz [Built-in]
WM: SwayFX + Noctalia
Terminal: foot
CPU: AMD Ryzen 7 PRO 7840U x86_64 (16) @ 3.30 GHz
GPU: AMD Radeon 780M Graphics [Integrated]
Memory: 32.00 GiB
Disk (/): 952.87 GiB
Bootloader: Limine (Secure boot enabled)
```
### Desktop PC
```
(not installed yet)
```

## Performance

- linux-cachyos-lto kernels
- rcu_lazy option on laptop for increased battery life
- auto-cpufreq, which is more well rounded than TLP or power-profiles-daemon
- thermald on laptop
