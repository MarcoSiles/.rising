#!/usr/bin/env bash

sudo dnf install --assumeyes ly

sudo systemctl disable --now lightdm

sudo systemctl disable --now getty@tty2.service

sudo systemctl enable --now ly@tty2.service

sudo semanage fcontext -a -t xdm_var_lib_t '/etc/ly/save.txt'

sudo restorecon -v '/etc/ly/save.txt'

sudo systemctl restart ly@tty2.service

# Configure the i3lock
#
# And how do I make the i3lock looks like ly, or maybe other tool that you can recomend me to just eruse the configuration to have a same setup to not work double
# Finished
#
# You cannot make the standard i3lock look exactly like ly out of the box because i3lock is extremely minimal. However, you can achieve a similar "single configuration file" workflow by using i3lock-color (a enhanced fork) combined with a wrapper script.
#
# This approach allows you to define all visual settings (colors, blur, clock, logo) in one script file, mimicking the config.ini experience of ly.
# Recommended Solution: i3lock-color + Wrapper Script
#
# The best tool for this on Fedora i3 is i3lock-color. It supports blurring, custom colors, clocks, and icons natively without needing external image manipulation tools during the lock event (making it fast).
# 1. Install Dependencies
#
# On Fedora, you may need to build i3lock-color from source or find a COPR repository, as it is not always in the default repos. You will also need imagemagick (for the blur script if not using built-in blur) and scrot or grim (for screenshots).
#
# Note: If building from source is too complex, the standard i3lock can be scripted, but i3lock-color is highly recommended for the "ly-like" aesthetic.
# 2. Create a Single Configuration Script
#
# Instead of configuring two tools, create one script (e.g., ~/.config/i3/lock.sh) that handles everything. This acts as your "config file."
#
# Create the file ~/.config/i3/lock.sh:
#
# #!/bin/bash
#
# # --- CONFIGURATION SECTION (Edit this only) ---
# # Colors (Hex RRGGBBAA) - Match your ly theme here
# COLOR_INSIDE="00000000"      # Transparent inside
# COLOR_RING="ccccccff"        # Light gray ring
# COLOR_TEXT="ffffffff"        # White text
# COLOR_WRONG="ff0000ff"       # Red for wrong password
# COLOR_VERIFY="00ff00ff"      # Green for verifying
#
# # Features
# SHOW_CLOCK=true
# BLUR_AMOUNT="5"              # Blur strength (if supported) or use script blur
# ICON_PATH="$HOME/.config/i3/lock-icon.png" # Optional: Your ly logo
#
# # --- END CONFIGURATION ---
#
# # Take a screenshot and blur it (simulates ly background)
# # Requires: scrot, imagemagick (convert)
# TMPBG='/tmp/lock_screen.png'
# scrot "$TMPBG"
# convert "$TMPBG" -blur 0x$BLUR_AMOUNT "$TMPBG"
#
# # Build the command
# CMD="i3lock -i '$TMPBG' \
#       --inside-color=$COLOR_INSIDE \
#       --ring-color=$COLOR_RING \
#       --text-color=$COLOR_TEXT \
#       --wrong-color=$COLOR_WRONG \
#       --verif-color=$COLOR_VERIFY \
#       --radius=90 --ring-width=10"
#
# if [ "$SHOW_CLOCK" = true ]; then
#     CMD="$CMD --clock --time-str='%H:%M' --date-str='%A, %b %d'"
# fi
#
# # Execute
# eval $CMD
#
# # Cleanup
# rm -f "$TMPBG"
#
#
# Make it executable:
#
# chmod +x ~/.config/i3/lock.sh
#
#
# 3. Update i3 Config
#
# Edit ~/.config/i3/config to use your new single script for both manual locking and suspend locking.
#
# # Use the script for manual lock
# bindsym $mod+Shift+l exec --no-startup-id ~/.config/i3/lock.sh
#
# # Use the script for suspend lock
# exec --no-startup-id xss-lock -- ~/.config/i3/lock.sh
#
#
# Alternative: betterlockscreen
#
# If you prefer a pre-made tool that manages caching and configuration for you (closer to "set and forget"), consider betterlockscreen.
#
#     How it works: You run betterlockscreen -u ~/path/to/image.jpg once to set the background. It caches blurred versions.
#
#     Locking: You simply run betterlockscreen -l.
#
#     Pros: Extremely fast (no image processing at lock time).
#
#     Cons: Slightly less flexible for dynamic color changes compared to a custom script.
#
# Summary
#
# To avoid "working double":
#
#     Keep ly for the login screen (configured in /etc/ly/config.ini).
#
#     Use the script above for locking. You only edit the CONFIGURATION SECTION in the script to match ly's colors.
#
#     Result: You have two config locations (/etc/ly/config.ini and ~/.config/i3/lock.sh), but the logic is separated by function (Login vs. Lock), which is unavoidable in Linux architecture. There is currently no single tool that acts as both a Display Manager and a Screen Locker for i3.
