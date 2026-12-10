#!/bin/bash

apps=(
    base-devel
    cmake
    cpio
    meson
    man-db
    man-pages
    git
    python
    python-pip
    ripgrep
    vim
    neovim
    python-pynvim
    imagemagick
    wget
    curl
    tmux
    ncdu
    btop
    yazi
    ueberzugpp # Image preview in Yazi
    resvg # SVG preview in Yazi
    rofi
    rofi-calc
    rofi-emoji
    zoxide # Directory jump
    jq
    fd
    fzf
    bat
    zsh
    zsh-completions
    nmap
    whois
    traceroute
    openbsd-netcat
    lsof
    inetutils # Network utilities (ftp, telnet, etc)
    bind
    vlc
    vlc-plugins-all
    ksnip # Annotate Screenshots
    7zip
    unzip
    rust
    alacritty
    xdg-terminal-exec # Starts Terminal=true apps in Alacritty, see config/xdg-terminals.list
    zenity # Dialog boxes
    nautilus # File manager
    sushi # Preview files in Nautilus
    loupe # Image viewer, see config/mimeapps.list
    papers # PDF viewer, see config/mimeapps.list
    nwg-look # GTK theme and icons manager
    rclone
    fuse3 # For Filen mounting
    docker
    docker-compose
    postgresql-libs
    pgcli
    dotnet-sdk
    noto-fonts-emoji
    ttf-jetbrains-mono-nerd
    otf-font-awesome
    papirus-icon-theme
    nvm
    yarn
    bc # vmrss dependency

    # PHP
    php
    composer

    # Sound and media
    pipewire
    pipewire-pulse
    wireplumber
    pavucontrol # PulseAudio volume control
    playerctl
    brightnessctl
    hidapi

    # Language servers (LSP)
    lua-language-server

    fwupd # Firmware update daemon
    hyprpolkitagent # Polkit agent for Hyprland
    exfatprogs # exFAT support
    usbutils # Usb utilities
    bolt # Thunderbolt 3 device manager
    bluez # Bluetooth protocol stack
    bluez-utils # bluetoothctl utility
    blueman # Bluetooth GUI manager
    gcr-4 # SSH agent, see env.arch
)

waylandApps=(
    wev # Wayland event viewer (find keycodes etc)
    waybar
    grim
    slurp
    swaync
    wtype
    wl-clipboard
    qt5-wayland
    qt6-wayland
)

hyprApps=(
    hyprlock
    hypridle
    hyprpaper
    hyprpicker
)

swayApps=(
    swaybg
    swayidle
    swaylock
)

i3Apps=(
    feh
    xclip
    i3lock
    i3status
    i3blocks
    arandr
    xss-lock
    lxappearance
    sysstat
)

fullApps=(
    freerdp
    kubectl
    signal-desktop
    solaar # Logitech devices manager
    keyd # Keyboard remapping daemon

    # Gnome Keyring
    libsecret
    gnome-keyring
    seahorse

    # Document and image tooling for Claude, see config/claude/CLAUDE.md
    uv
    pandoc-cli
    typst
    poppler
    qpdf
    tesseract
    tesseract-data-eng
    tesseract-data-nor
    libreoffice-still
    librsvg
    graphviz
    mermaid-cli
)

if [ "$FULL_INSTALL" = "y" ]; then
    apps+=("${fullApps[@]}")
fi

if [ "$HYPR" = "y" ]; then
    apps+=("${waylandApps[@]}" "${hyprApps[@]}")
fi

if [ "$SWAY" = "y" ]; then
    apps+=("${waylandApps[@]}" "${swayApps[@]}")
fi

if [ "$I3" = "y" ]; then
    apps+=("${i3Apps[@]}")
fi

# Upgrade only when something is missing: installing against a stale database is a partial upgrade
mapfile -t missing < <(pacman -T "${apps[@]}" || true)
if [ ${#missing[@]} -gt 0 ]; then
    sudo pacman -Syu --needed --noconfirm "${missing[@]}"
fi

systemctl --user enable --now gcr-ssh-agent.socket
