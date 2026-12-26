#!/bin/bash

wallpaper=$(ls ~/wallpapers/ | dmenu -i)
wallpaperPath="$HOME/wallpapers/$wallpaper"

whichScreen=$(echo -e "primary\nsecondary\nboth" | dmenu -i)

if [[ "$whichScreen" == "both" ]]; then

  echo $wallpaperPath > $HOME/.config/wallust/wallpaper_path/primaryWallpaper
  echo $wallpaperPath > $HOME/.config/wallust/wallpaper_path/secondaryWallpaper
  xwallpaper --output HDMI-1 --zoom $wallpaperPath
  xwallpaper --output eDP-1 --zoom $wallpaperPath

elif [[ "$whichScreen" == "primary" ]]; then
  echo $wallpaperPath > $HOME/.config/wallust/wallpaper_path/primaryWallpaper
  xwallpaper --output HDMI-1 --zoom $wallpaperPath

else
  echo $wallpaperPath > $HOME/.config/wallust/wallpaper_path/secondaryWallpaper
  xwallpaper --output eDP-1 --zoom $wallpaperPath

fi

wallust run $wallpaperPath


