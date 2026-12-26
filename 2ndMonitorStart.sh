#!/bin/bash

export WALLUST_MONITOR=secondary
wallpaper=$(cat "$HOME/.config/wallust/wallpaper_path/secondaryWallpaper")

st -e bash -c "wallust run \"$wallpaper\"; exec bash" &

st -e bash -c "wallust run \"$wallpaper\"; alsamixer" &

st -e bash -c "wallust run \"$wallpaper\"; vim ~/writing/during.md" &
