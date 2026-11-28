# My NixOS config
Simple and easy-to-maintain NixOS configuration that I use on all of my devices, using flakes and hjem.

![My KDE desktop setup](./assets/kde-catppuccin.webp)
Rice not included (yet)

## ⚡️ Performance
This setup will substantially outperform a standard Linux configuration in heat efficiency, power efficiency, and performance, due to the following tweaks:
- `linux-cachyos-lto-zen4` kernel
- `power-profiles-daemon` [(why?)](https://gitlab.freedesktop.org/upower/power-profiles-daemon#why-not)
- `ananicy-cpp` for better process priority management
- Enabled `rcu_lazy` option of CachyOS kernels for increased battery life
- Chromium-based browser, which is faster and more memory-efficient than Gecko

## 💻 Software
- [Helium Browser](https://helium.computer/) - Ungoogled Chromium fork with many enhancements
- [ChiPass](https://chipass.org/) - KeePassXC fork with QT6 support and no AI code
- [dwproton](https://dawn.wine/dawn-winery/dwproton) - Proton fork with Proton-EM Wayland patches and anime gaming improvements
- Helium PWAs to replace most Electron apps
- [MPC-QT](https://mpc-qt.github.io/) - Simple non-Kirigami QT video player using mpv
- [Qalculate](https://qalculate.github.io/) - The most powerful desktop calculator
- A full suite of creative software, including Ableton Live and Photon Studio

## 🛜 Networking
Uses iwd with systemd instead of NetworkManager, which can establish a connection significantly faster. Powered by [my iwd configuration flake](https://gitlab.com/sofiablahaj/iwd-nix)

[Why you should stop using NetworkManager](https://gitlab.com/sofiablahaj/iwd-nix/-/blob/main/Why-not-nm.md?ref_type=heads)

## 🛡️ Security
- Apparmor
- Firewalld with nftables backend
- No root login

## 🏡 Simplicity
A basic, easy-to-maintain config

- hjem: Config files written in the original language, rather than often poorly-documented Home Manager options [(example of poor HM experience)](https://gitlab.com/sofiablahaj/nix/-/blob/42c10c95a810d8120b49f43adc5e2ef261a28bf6/modules/system/desktop/wm/wms/sway.nix#L82)
- hjem-impure: No system rebuild required for dotfile updates
- Just Flakes: No complex abstractions or frameworks like flake-parts or denful
- import-tree: No tracking down where imports came from

---

I learned Nix using this amazing guide: https://nixos-and-flakes.thiscute.world/nixos-with-flakes/

(No AI was used in the creation of this repository)
