# Arch Linux Niri Configuration

Beautiful!, aint it?
<img width="1280" height="729" alt="niri2" src="https://github.com/user-attachments/assets/87c9e929-1112-4a86-826c-5cab30badc93" />


A personal collection of configuration files for an Arch Linux desktop built around the Niri Wayland compositor. It brings together window-management, appearance, shell, terminal, media, and editor settings for a keyboard-driven desktop workflow.
## Personal additions
**Fish Functions**

conv - editor friendly output format conversion of videos

deldup - delete duplicate files, i think it asks you the extension u wanna delete.

renum - renames all the files in a folder, if it has numbering like file1, file2xyzx into simple 1, 2, 3, 4
especially useful when editing and you have bunch of clips downloaded in messy names.

deletefil - delete files with specified extension : used to delete the raw files after converting to useful formats

wav2opus - converts uncompressed loseless to lossy but good quality format.



## What it includes

- **Niri desktop:** Tiling and workspace behavior, multi-monitor settings, window rules, startup applications, and shortcuts for navigation, window sizing, audio, brightness, and screenshots.
- **Desktop utilities:** Waybar status bar, Wofi application launcher, Mako notifications, and Hyprlock lock screen.
- **Look and feel:** GTK appearance settings and themes/styles for Waybar, Wofi, Kitty, and Yazi, including Catppuccin-inspired colors.
- **Shell and terminal:** Fish configuration with Vim-style key bindings, Fastfetch startup display, zoxide integration, aliases, and helper functions; Kitty terminal settings.
- **Files and editing:** Yazi file-manager settings and key mappings, plus a Neovim setup based on LazyVim.
- **Media:** MPD configured for PipeWire and a visualizer FIFO; mpv profiles, shaders, and playback shortcuts for video processing and anime upscaling.

## Repository layout

Each top-level directory contains settings for the application named by that directory: `niri`, `waybar`, `wofi`, `mako`, `hypr`, `fish`, `kitty`, `fastfetch`, `nwg-look`, `yazi`, `mpd`, `mpv`, and `nvim`. Some directories also contain scripts, themes, plugins, or application-specific supporting files.

## Applying the configuration

This repository is a set of configuration files, not an installer or a complete system image. Review the files and selectively copy the settings you want into the corresponding application configuration directories. Adapt monitor names, installed application commands, and file locations to your system before using them.

Some settings refer to machine-specific absolute paths (for example, media and wallpaper locations), so they will need editing on another machine. Back up existing configuration before replacing it.
