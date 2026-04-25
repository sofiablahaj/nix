echo """
This script must ONLY be run from a live NixOS system, not an installed one or another distro!
An internet connection is required prior to starting.
Your disks will be wiped!

"""
echo -n "Do you want to continue? (y/n): "
read -r response

if [[ "$response" == "n" ]]; then
    exit 1
fi

nix profile add nixpkgs#fzf --extra-experimental-features "nix-command flakes"

git clone "https://gitlab.com/sofiablahaj/nix.git"

choices=("Thinkpad" "Desktop" "Generic VM" "Custom")
selected=$(printf "%s\n" "${choices[@]}" | fzf --header "Choose a system template")

if [ "$selected" = "Thinkpad" ]; then
  export NIXOS_INSTALLING_SYSTEM="thonkpad"
  cp nix/hosts/thonkpad/disko.nix /tmp/disko.nix

elif [ "$selected" = "Desktop" ]; then
  export NIXOS_INSTALLING_SYSTEM="nixbox"
  cp nix/hosts/desktop/disko.nix /tmp/disko.nix

elif [ "$selected" = "Generic VM" ]; then
  export NIXOS_INSTALLING_SYSTEM="generic"
  cp nix/hosts/generic/disko.nix /tmp/disko.nix

elif [ "$selected" = "Custom" ]; then
  export NIXOS_INSTALLING_SYSTEM="nixos"
  cp nix/hosts/generic/disko.nix /tmp/disko.nix
  cp -r nix/hosts/template nix/hosts/nixos

  choices=("AMD Ryzen" "Intel" "Other")
  selected=$(printf "%s\n" "${choices[@]}" | fzf --header "Choose your CPU")
  if [ "$selected" = "AMD Ryzen" ]; then
    sed -i "11 a ../../modules/system/hardware/amd-cpu.nix" nix/hosts/nixos
  elif [ "$selected" = "Intel" ]; then
    sed -i "11 a ../../modules/system/hardware/intel-cpu.nix" nix/hosts/nixos
  elif [ "$selected" = "Other" ]; then
    sed -i "11 a ../../modules/system/kernel/linux.nix" nix/hosts/nixos
  fi

  choices=("AMD" "Intel" "NVIDIA")
  selected=$(printf "%s\n" "${choices[@]}" | fzf --header "Choose your GPU")
  if [ "$selected" = "AMD" ]; then
    sed -i "12 a ../../modules/system/hardware/amd-gpu.nix" nix/hosts/nixos
  elif [ "$selected" = "Intel" ]; then
    sed -i "12 a ../../modules/system/hardware/intel-gpu.nix" nix/hosts/nixos
  elif [ "$selected" = "NVIDIA" ]; then
    sed -i "12 a ../../modules/system/hardware/nvidia-gpu.nix" nix/hosts/nixos
  fi


  choices=("Yes" "No")
  selected=$(printf "%s\n" "${choices[@]}" | fzf --header "Are you on a laptop or other portable device?")
  if [ "$selected" = "Yes" ]; then
    sed -i "13 a ../../modules/system/hardware/laptop.nix" nix/hosts/nixos
  fi

  #choices=("Sway")
  #selected=$(printf "%s\n" "${choices[@]}" | fzf --header "Choose your Desktop Environment")

  nixos-generate-config --no-filesystems --root /mnt
  sudo mv /etc/nixos/hardware-configuration.nix nix/hosts/nixos/hardware.nix
fi

#nvim /tmp/disko.nix
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount /tmp/disko.nix

sudo cp -f nix/* /mnt/etc/nixos

sudo nixos-install --flake /mnt/etc/nixos/flake.nix#"$NIXOS_INSTALLING_SYSTEM"
echo "System installed!"
systemctl reboot
