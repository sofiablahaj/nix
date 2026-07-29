if (echo $XDG_CURRENT_DESKTOP) = "sway"
    foot -a tetonix-dialog -e $1
else if (echo $XDG_CURRENT_DESKTOP) = "kde"
    konsole --profile tetonix-dialog
