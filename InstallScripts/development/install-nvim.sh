#!/usr/bin/env bash

sudo dnf install --assumeyes nvim

set -U EDITOR /usr/bin/nvim

export EDITOR=nvim
export VISUAL=nvim

sudo dnf install --assumeyes fzf ripgrep fd

# something to do is the add the .desktop app to run thisthing this is the Leo yapping
# To manage default applications on Fedora, you can use the Settings GUI or command-line tools like xdg-mime.
# Setting Firefox as Default Browser
#
# You can set Firefox as the default browser directly from the terminal using:
#
# firefox --setDefaultBrowser
#
#
# Alternatively, you can verify the current default web browser using:
#
# xdg-settings get default-web-browser
#
#
# Configuring Text Editing with Neovim in Terminal
#
# Linux does not have a single global "text editor" command that automatically opens in a terminal and launches nvim for all file types. Instead, you must associate specific MIME types (like text/plain) with a custom .desktop file that launches your terminal emulator and nvim.
#
#     Create a Desktop File: Create a file named nvim-terminal.desktop in ~/.local/share/applications/.
#
#     Configure Exec Line: Set the Exec line to launch your preferred terminal (e.g., gnome-terminal) with nvim.
#
#     [Desktop Entry]
#     Type=Application
#     Name=Neovim in Terminal
#     Exec=gnome-terminal -- nvim %f
#     Terminal=false
#     MimeType=text/plain;text/x-script;text/x-python;
#     NoDisplay=true
#
#
#     Set Default: Associate this desktop file with your desired text file types:
#
#     xdg-mime default nvim-terminal.desktop text/plain
#
#
# Note that if you simply want to open a file in nvim from the terminal, you can directly run nvim filename.txt. The desktop file method is primarily for GUI applications (like file managers) to know how to open text files.
