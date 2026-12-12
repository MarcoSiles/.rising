#!/usr/bin/env bash

# WIP

# Rust stuff but now there is in the development install-rust
# curl --proto '=https' --tlsv1.2 https://sh.rustup.rs -sSf | sh

# RMPC there is this 2 options you have to chose one
# This is the first step to install the rmpc
sudo dnf install --assumeyes mpd mpc ncmpcpp

# now we have to configure the mpd and the mpc things we have to get the where it is installed and
# where to find some files, or store theme, so I have created a dot file to put that also we need
# a create a empty folder for other thing also in the mpd dotfile in the .config files, so that, dont forget that
#

cargo install rmpc --locked
# cargo binstall rmpc --locked # this may be the other way to do it
