#!/usr/bin/env bash

chosen=$(printf "Catppuccin Mocha Blue\nCatppuccin Mocha Maroon\nEverforest Dark\nGruvbox Dark\nNord Dark" | fuzzel -d --config=$HOME/.config/fuzzel/config.ini)

case "$chosen" in 
    "Catppuccin Mocha Blue") 
        cp $HOME/Documents/dotfiles/config/fuzzel/themes/catppuccin-blue.ini $HOME/Documents/dotfiles/config/fuzzel/config.ini; 
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-blue.lua $HOME/Documents/dotfiles/config/hypr/hyprland.lua;
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-hyprlock.conf $HOME/Documents/dotfiles/config/hypr/hyprlock.conf;
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-hyprpaper.conf $HOME/Documents/dotfiles/config/hypr/hyprpaper.conf;
        cp $HOME/Documents/dotfiles/config/mako/themes/catppuccin-blue $HOME/Documents/dotfiles/config/mako/config;
        cp $HOME/Documents/dotfiles/config/waybar/theme/catppuccin-blue.css $HOME/Documents/dotfiles/config/waybar/theme/colors.css;
        cp $HOME/Documents/dotfiles/config/alacritty/themes/catppuccin.toml $HOME/Documents/dotfiles/config/alacritty/colors.toml;
        #cp $HOME/Documents/dotfiles/config/kitty/themes/Catppuccin-Mocha.conf $HOME/Documents/dotfiles/config/kitty/theme.conf;
        hyprctl reload;
        makoctl reload;
        killall waybar; waybar &
        killall hyprpaper; hyprpaper &
        gsettings set org.gnome.desktop.interface gtk-theme Catppuccin-Mocha-Blue;
        gsettings set org.gnome.desktop.wm.preferences theme Catppuccin-Mocha-Blue;
        notify-send "Theme Changed" "Applied: Catppuccin Mocha" --icon ~/.config/mako/success.png;;
    "Catppuccin Mocha Maroon") 
        cp $HOME/Documents/dotfiles/config/fuzzel/themes/catppuccin-red.ini $HOME/Documents/dotfiles/config/fuzzel/config.ini; 
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-red.lua $HOME/Documents/dotfiles/config/hypr/hyprland.lua;
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-hyprlock.conf $HOME/Documents/dotfiles/config/hypr/hyprlock.conf;
        cp $HOME/Documents/dotfiles/config/hypr/themes/catppuccin-hyprpaper.conf $HOME/Documents/dotfiles/config/hypr/hyprpaper.conf;
        cp $HOME/Documents/dotfiles/config/mako/themes/catppuccin-red $HOME/Documents/dotfiles/config/mako/config;
        cp $HOME/Documents/dotfiles/config/waybar/theme/catppuccin-red.css $HOME/Documents/dotfiles/config/waybar/theme/colors.css;
        cp $HOME/Documents/dotfiles/config/alacritty/themes/catppuccin.toml $HOME/Documents/dotfiles/config/alacritty/colors.toml;
        #cp $HOME/Documents/dotfiles/config/kitty/themes/Catppuccin-Mocha.conf $HOME/Documents/dotfiles/config/kitty/theme.conf;
        hyprctl reload;
        makoctl reload;
        killall waybar; waybar &
        killall hyprpaper; hyprpaper &
        gsettings set org.gnome.desktop.interface gtk-theme Catppuccin-Mocha-Maroon;
        gsettings set org.gnome.desktop.wm.preferences theme Catppuccin-Mocha-Maroon;
        notify-send "Theme Changed" "Applied: Catppuccin Mocha" --icon ~/.config/mako/success.png;;
    "Everforest Dark") 
        cp $HOME/Documents/dotfiles/config/fuzzel/themes/everforest.ini $HOME/Documents/dotfiles/config/fuzzel/config.ini; 
        cp $HOME/Documents/dotfiles/config/hypr/themes/everforest.lua $HOME/Documents/dotfiles/config/hypr/hyprland.lua;
        cp $HOME/Documents/dotfiles/config/hypr/themes/everforest-hyprlock.conf $HOME/Documents/dotfiles/config/hypr/hyprlock.conf;
        cp $HOME/Documents/dotfiles/config/hypr/themes/everforest-hyprpaper.conf $HOME/Documents/dotfiles/config/hypr/hyprpaper.conf;
        cp $HOME/Documents/dotfiles/config/mako/themes/everforest $HOME/Documents/dotfiles/config/mako/config;
        cp $HOME/Documents/dotfiles/config/waybar/theme/everforest.css $HOME/Documents/dotfiles/config/waybar/theme/colors.css;
        #cp $HOME/Documents/dotfiles/config/kitty/themes/Everforest-Dark-Hard.conf $HOME/Documents/dotfiles/config/kitty/theme.conf;
        cp $HOME/Documents/dotfiles/config/alacritty/themes/everforest-hard.toml $HOME/Documents/dotfiles/config/alacritty/colors.toml;
        hyprctl reload;
        makoctl reload;
        killall waybar; waybar &        
        killall hyprpaper; hyprpaper &
        gsettings set org.gnome.desktop.interface gtk-theme Everforest-Dark-Medium;
        gsettings set org.gnome.desktop.wm.preferences theme Everforest-Dark-Medium
        notify-send "Theme Changed" "Applied: Everforest Dark" --icon ~/.config/mako/success.png;;
    "Gruvbox Dark") 
        cp $HOME/Documents/dotfiles/config/fuzzel/themes/gruvbox-dark.ini $HOME/Documents/dotfiles/config/fuzzel/config.ini; 
        cp $HOME/Documents/dotfiles/config/hypr/themes/gruvbox-dark.lua $HOME/Documents/dotfiles/config/hypr/hyprland.lua;
        cp $HOME/Documents/dotfiles/config/hypr/themes/gruvbox-dark-hyprlock.conf $HOME/Documents/dotfiles/config/hypr/hyprlock.conf;
        cp $HOME/Documents/dotfiles/config/hypr/themes/gruvbox-dark-hyprpaper.conf $HOME/Documents/dotfiles/config/hypr/hyprpaper.conf;
        cp $HOME/Documents/dotfiles/config/mako/themes/gruvbox-dark $HOME/Documents/dotfiles/config/mako/config;
        cp $HOME/Documents/dotfiles/config/waybar/theme/gruvbox.css $HOME/Documents/dotfiles/config/waybar/theme/colors.css;
        #cp $HOME/Documents/dotfiles/config/kitty/themes/Gruvbox-Dark-Hard.conf $HOME/Documents/dotfiles/config/kitty/theme.conf;
        cp $HOME/Documents/dotfiles/config/alacritty/themes/gruvbox-dark.toml $HOME/Documents/dotfiles/config/alacritty/colors.toml;
        hyprctl reload;
        makoctl reload;
        killall waybar; waybar &
        killall hyprpaper; hyprpaper &
        gsettings set org.gnome.desktop.interface gtk-theme Gruvbox-B-LB-Dark;
        gsettings set org.gnome.desktop.wm.preferences theme Gruvbox-B-LB-Dark
        notify-send "Theme Changed" "Applied: Gruvbox Dark" --icon ~/.config/mako/success.png;;
    "Nord Dark") 
        cp $HOME/Documents/dotfiles/config/fuzzel/themes/nord-dark.ini $HOME/Documents/dotfiles/config/fuzzel/config.ini; 
        cp $HOME/Documents/dotfiles/config/hypr/themes/nord-dark.lua $HOME/Documents/dotfiles/config/hypr/hyprland.lua;
        cp $HOME/Documents/dotfiles/config/hypr/themes/nord-dark-hyprlock.conf $HOME/Documents/dotfiles/config/hypr/hyprlock.conf;
        cp $HOME/Documents/dotfiles/config/hypr/themes/nord-dark-hyprpaper.conf $HOME/Documents/dotfiles/config/hypr/hyprpaper.conf;
        cp $HOME/Documents/dotfiles/config/mako/themes/nord-dark $HOME/Documents/dotfiles/config/mako/config;
        cp $HOME/Documents/dotfiles/config/waybar/theme/nord.css $HOME/Documents/dotfiles/config/waybar/theme/colors.css;
        #cp $HOME/Documents/dotfiles/config/kitty/themes/Nord-Dark.conf $HOME/Documents/dotfiles/config/kitty/theme.conf;
        cp $HOME/Documents/dotfiles/config/alacritty/themes/nord.toml $HOME/Documents/dotfiles/config/alacritty/colors.toml;
        hyprctl reload;
        makoctl reload;
        killall waybar; waybar &
        killall hyprpaper; hyprpaper &
        gsettings set org.gnome.desktop.interface gtk-theme Nordic-darker;
        gsettings set org.gnome.desktop.wm.preferences theme Nordic-darker
        notify-send "Theme Changed" "Applied: Nord Dark" --icon ~/.config/mako/success.png;;
esac
