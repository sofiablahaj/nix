{ ... }:

{
  hjem = {
    clobberByDefault = true;
    users = {
      sofia = {
        user = "sofia";
        directory = "/home/sofia";
        files.".config/fish/config.fish".text =
          "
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
  #    nh os switch /home/sofia/nix --accept-flake-config
  #  else #1 = 'e'
  #    nvim /home/sofia/nix
  #  end
  #end

  alias s='eza --icons'
  alias i='impala'
  alias b='bat --paging=never --theme-dark=Catppuccin\ Mocha'
  alias comp='clang++ -Weverything main.cpp -o main; read; ./main'
  alias net-reset='sudo systemctl restart iwd systemd-networkd systemd-resolved'

end
        ";
      };
      school = {
        user = "school";
        directory = "/home/school";
      };
      ava = {
        user = "ava";
        directory = "/home/ava";
      };
    };
  };
}
