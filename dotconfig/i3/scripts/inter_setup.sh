#!/bin/bash

sleep 10
xkbcomp -I$HOME/.config/xkb $HOME/.config/xkb/keymap $DISPLAY

# xmodmap -e "add mod4 = Menu"
# xmodmap -e "remove Mod1 = Alt_R"
# xmodmap -e "clear Mod3"
# xmodmap -e "add Mod3 = Alt_R"
