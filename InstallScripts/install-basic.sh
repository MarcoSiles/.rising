#!/usr/bin/env bash
## ---------------------------
## Fedora init setup
## ---------------------------

# args=$(getopt -o i:d:f: -l init,directory:,file: -- "$@")
# eval set -- "$args"
#
# while true; do
#   case "$1" in
#     -i|--init) init_mode=true; shift ;;
#     -d|--directory) DIRECTORY="$2"; shift 2 ;;
#     -f|--file) FILE="$2"; shift 2 ;;
#     --) shift; break ;;
#     *) echo "Opción desconocida"; exit 1 ;;
#   esac
# done
if [[ " $* " == *" --init "* ]]; then
  echo "## ---------------------------"
  echo "## Fedora init setup...       "
  echo "## ---------------------------"
  # This is for the implementation of the rmpfusion repos for fedora
  sudo dnf --assumeyes install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

  # This is for enable the installation of the flathub apps
  flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

  echo "## ---------------------------"
  echo "## i3 init setup...           "
  echo "## ---------------------------"

  # This is fora i3 (Key mapping)
  sudo dnf install xdotool

  # This is for taking screen shots (configured in i3)
  sudo dnf install --assumeyes ksnip

  xmodmap -e "remove mod1 = Alt_R"
  xmodmap -e "clear mod3"
  xmodmap -e "add mod3 = Alt_R"
fi

DIRECTORY=""
FILE=""

for arg in "$@"; do
  case $arg in
  --directory*)
    DIRECTORY="${arg#*=}"
    ;;
  --file*)
    FILE="${arg#*=}"
    ;;
  esac
done

if [[ -n "$DIRECTORY" && -n "$FILE" ]]; then
  # Ejecuta solo ese archivo
  source "$DIRECTORY/$FILE"
elif [[ -n "$DIRECTORY" ]]; then
  # Ejecuta todos los archivos en el directorio
  for script in "$DIRECTORY"/*.sh; do
    [[ -f "$script" ]] && source "$script"
  done
else
  # Ejecuta todos los archivos en todos los directorios
  for dir in */; do
    for script in "$dir"/*.sh; do
      [[ -f "$script" ]] && source "$script"
    done
  done
fi
## ---------------------------
## Install alacrity
## ---------------------------
## ---------------------------
## Install nvim
## ---------------------------

## ---------------------------
## Install steam
## ---------------------------

## ---------------------------
## Install rmpc
## ---------------------------
## ---------------------------
## Install vlc
## ---------------------------
## ---------------------------
## Install pixelorama
## ---------------------------
## ---------------------------
## Install inkscape
## ---------------------------
