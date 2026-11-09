if status is-interactive
  function fish_greeting
    hyfetch
  end
  if set -q ZELLIJ
  else
    zellij
  end

  #function n
  #  if test $1 = 0
  #    nix flake update
  #    nh os switch /home/sofia/nix --accept-flake-config
  #  else #1 = 'e'
  #    nvim /home/sofia/nix
  #  end
  #end

  alias s='eza --icons'
  alias i='impala'
  alias v='nvim'
  alias vg='zed'
  alias b='bat --paging=never --theme-dark=Catppuccin\ Mocha'
  alias comp='clang++ -Weverything main.cpp -o main; ./main'
  alias net-reset='sudo systemctl restart iwd systemd-networkd systemd-resolved'
  alias mp='mpc-qt'

end
