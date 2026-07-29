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

git clone "https://gitlab.com/sofiablahaj/nix.git"

nixos-generate-config --no-filesystems --root /mnt
sudo mv /etc/nixos/hardware-configuration.nix nix/hosts/nixos/hardware.nix

sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount /tmp/disko.nix

sudo cp -f nix/* /mnt/etc/nixos

sudo nixos-install --flake /mnt/etc/nixos/flake.nix#"$NIXOS_INSTALLING_SYSTEM"
echo "System installed!"
systemctl reboot

sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=0+2+7 /dev/nvme0n1p2
