#!/bin/bash

hyprctl switchxkblayout current next

LAYOUT=$(hyprctl devices -j | jq -r '.keyboards[] | select(.main == true) | .active_keymap')

notify-send "⌨ Раскладка" "$LAYOUT"
