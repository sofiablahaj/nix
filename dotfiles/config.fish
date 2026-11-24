if status is-interactive
  function fish_greeting
    hyfetch
  end
  if set -q ZELLIJ
  else
    zellij
  end

  function nx
    if test $1 = 0
      nh os switch /home/sofia/nix --accept-flake-config
    else if $1 = 'edit'
      nvim /home/sofia/nix
    else if $1 = 'update'
      cd /home/sofia/nix
      sudo nix flake update
      nh os switch /home/sofia/nix --accept-flake-config
    end
  end

  alias s='eza --icons'
  alias i='impala'
  alias v='nvim'
  alias vg='zed'
  alias f='yazi'
  alias fg='dolphin'
  alias mp='mpc-qt'
  alias m='fd'
  alias sc='systemctl'
  alias b='bat --paging=never --theme-dark=Catppuccin\ Mocha'
  alias comp='clang++ -Weverything main.cpp -o main; ./main'
  alias net-reset='sudo systemctl restart iwd systemd-networkd systemd-resolved'
  alias del-qml-cache='bash -c find ${XDG_CACHE_HOME:-$HOME/.cache}/**/qmlcache -type f -delete'
end
