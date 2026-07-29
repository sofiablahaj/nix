export TETONIX_PRIVESC="sudo"

echo "Cleaning nix paths" | lolcat

if not test -f $1
    $TETONIX_PRIVESC nix-collect-garbage -d
    $TETONIX_PRIVESC nh clean all
else if $1 = "-u"
    nix-collect-garbage -d
else if $1 = "-s"
    nix-collect-garbage
