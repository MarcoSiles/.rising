#!/usr/bin/env bash

# Rust stuff but now there is in the development install-rust
# curl --proto '=https' --tlsv1.2 https://sh.rustup.rs -sSf | sh

sudo dnf install --assumeyes glib2-devel gtk3-devel pango-devel gdk-pixbuf2-devel libdbusmenu-gtk3-devel cairo-devel jq

cd ~/Downloads

# ---------- install latest eww bar ----------

git clone https://github.com/elkowar/eww

cargo build --release --no-default-features --features x11

cd target/release

chmod +x ./eww

mkdir $HOME/.local/bin

cp ./eww $HOME/.local/bin/eww

cd $HOME/Downloads/

rm -r $HOME/Downloads/eww/
