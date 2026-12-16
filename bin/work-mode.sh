#!/bin/sh
# Work mode: jump to the work workspace, start work Brave and the pi terminal
# if they aren't already running. Window rules in hyprland.lua place them.
WS=10

hyprctl dispatch "hl.dsp.focus({ workspace = $WS })" >/dev/null

clients=$(hyprctl clients)

echo "$clients" | grep -q 'class: brave-work' ||
    setsid -f brave --user-data-dir="$HOME/.local/share/brave-work" --class=brave-work >/dev/null 2>&1

echo "$clients" | grep -q 'class: work-term' ||
    setsid -f kitty --class=work-term ssh pi -t 'bash -l -c herdr' >/dev/null 2>&1
