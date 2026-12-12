#!/usr/bin/env bash

sudo dnf config-manager addrepo --from-repofile=https://repo.librewolf.net/librewolf.repo

sudo dnf install --assumeyes librewolf

# Then you need to enter the about:confing a disable the "resistFingerPrint"
# to next update the fariable that goes like "*fingerPrintingProtection.overrides" with this "+AllTargets, -CSSPrefersColorScheme" to enable the selection of the color scheme to be dark by default
# and also search in the themes the gruvbox dark theme that is the best one
