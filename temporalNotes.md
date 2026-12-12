# Part of the temporal notes
### Well the date is 2026-04-26
The current states is that I was trying to install the fonts of the JetBrains Nerd font in the project but I wasnt doing that well I perform some code that Leo yapping tell me to do and work well, so for the moment this is the current steps to follow(colored note,  there is a guide and just one command to install the jetbrains nerd font in his github page so maybe that is a better solution)

1. Download nerd font from www.nerdfonts.com
2. Perform this command `unzip JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMonoNerdFont` (make it sure that the ./local/share/fonts directory exists
3. Update fonts cache `fc-cache -fv`
4. Put in the file of alacritty.toml
```
[font]
size = 12.0

[font.normal]
family = "JetBrainsMono Nerd Font"
style = "Regular"

[font.bold]
family = "JetBrainsMono Nerd Font"
style = "Bold"

[font.italic]
family = "JetBrainsMono Nerd Font"
style = "Italic"   
```
This file should be in the directory ~/.config/alacritty/alacritty.toml
after that it should be already put the font for your alacritty terminal
gud job son of a woman


### Well the date is 2026-04-27
Well today I learn that there is a way to remap some keys so you can use that in the i3 with ==xdotool== but this you have to install so the is other tool that I have to add to the install also, make a sh tool to install that thing also for the i3 things 


### Well the date is 2026-07-11
Well today I make something That I have to replicate that is the mouse pad working as expected also fixing the scrolling like the windows one this is on the /etc/X11/xorg.conf.d/30-touchpad.conf
I create this in the nvim running as sudo in the :Ex % create a file and in that I put the content of ..
```conf
Section "InputClass"
    Identifier "touchpad"
    Driver "libinput"
    MatchIsTouchpad "on"
    Option "Tapping" "on"
    Option "TappingButtonMap" "lmr"
    Option "NaturalScrolling" "on"
EndSection
```
Something that I also do is adding this in the ~/.local/share/fastfetch/ci-eww.jsonc
This is some of the info That I could get for the display in eww with this I can perform weather command in eww
```
;;(defpoll weather :interval "60s" "fastfetch -c ci | grep Weather | awk -F ': ' '{print $2}'")
(defpoll weatherIcon :interval "60s" "fastfetch -c ci | grep Weather | awk -F '- ' '{print $2}' | awk -F '(' '{print $1}'")
(defpoll weather :interval "60s" "fastfetch -c ci | grep Weather | awk '{print $2}'")
```



