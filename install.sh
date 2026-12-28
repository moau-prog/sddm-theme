#!/bin/bash
# SDDM Frieren Theme Installation Script
# Copyright (c) 2026 moau-prog
# Licensed under GPL-3.0-or-later
# https://github.com/moau-prog

set -e

THEME_NAME="sddm-theme"
THEME_DIR="/usr/share/sddm/themes/${THEME_NAME}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "  SDDM Theme Installer"
echo "  Copyright (c) 2026 moau-prog"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Error: This script must be run as root (use sudo)"
    exit 1
fi

# Check if SDDM is installed
if ! command -v sddm &> /dev/null; then
    echo "Error: SDDM is not installed on your system"
    echo "Please install SDDM first: sudo pacman -S sddm (Arch) or sudo apt install sddm (Debian/Ubuntu)"
    exit 1
fi

# SDDM selects the Qt 6 greeter for themes with QtVersion=6.
if ! command -v sddm-greeter-qt6 &> /dev/null; then
    echo "Error: the SDDM Qt 6 greeter (sddm-greeter-qt6) is not installed"
    echo "Install the Qt 6 greeter and the theme's Qt 6 QML modules before continuing."
    exit 1
fi

# Test the theme before changing the active login screen. Some distributions
# do not provide an offscreen Qt platform, so only confirmed errors are fatal.
if command -v timeout &> /dev/null && CHECK_LOG=$(mktemp); then
    echo "Checking the theme with the Qt 6 greeter..."
    CHECK_STATUS=0
    QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software QT_IM_MODULE= \
        timeout 5s sddm-greeter-qt6 --test-mode --theme "$SCRIPT_DIR" > "$CHECK_LOG" 2>&1 || CHECK_STATUS=$?

    if grep -Eq 'module ".*" is not installed|module .*plugin.*(not found|cannot be loaded)|Fallback to embedded theme|\.svg: Unsupported image format' "$CHECK_LOG"; then
        echo "Error: the theme could not load with the installed Qt 6 modules or plugins:"
        cat "$CHECK_LOG"
        rm "$CHECK_LOG"
        echo "Install the missing dependencies listed in README.md and try again."
        exit 1
    fi

    if [ "$CHECK_STATUS" -ne 124 ] || ! grep -q 'Adding view for' "$CHECK_LOG"; then
        echo "Warning: could not verify the theme offscreen. Run ./preview.sh before restarting SDDM."
    fi
    rm "$CHECK_LOG"
else
    echo "Warning: could not run the offscreen dependency check. Run ./preview.sh before restarting SDDM."
fi

# Backup existing theme if it exists
if [ -d "$THEME_DIR" ]; then
    echo "Backing up existing theme..."
    mv "$THEME_DIR" "${THEME_DIR}.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Create theme directory
echo "Installing theme to $THEME_DIR..."
mkdir -p "$THEME_DIR"

# Copy theme files
cp -r "$SCRIPT_DIR"/* "$THEME_DIR/"

# Create metadata.desktop file
cat > "$THEME_DIR/metadata.desktop" <<EOL
[SddmGreeterTheme]
Name=sddm-theme
Description=A beautiful SDDM login screen theme inspired by Frieren: Beyond Journey's End
Author=moau-prog
Website=https://github.com/moau-prog
License=GPL-3.0-or-later
Type=sddm-theme
Version=1.0
ConfigFile=Themes/theme.conf
MainScript=Main.qml
Theme-Id=sddm-theme
Theme-API=2.0
QtVersion=6
EOL

# Set correct permissions
chown -R root:root "$THEME_DIR"
chmod -R 755 "$THEME_DIR"

# Update SDDM configuration
SDDM_CONF="/etc/sddm.conf.d/sddm.conf"
mkdir -p /etc/sddm.conf.d

if [ -f "$SDDM_CONF" ]; then
    # Backup existing config
    cp "$SDDM_CONF" "${SDDM_CONF}.backup.$(date +%Y%m%d_%H%M%S)"
    # Update or add Current theme
    if grep -q "^Current=" "$SDDM_CONF"; then
        sed -i "s|^Current=.*|Current=${THEME_NAME}|" "$SDDM_CONF"
    else
        if grep -q "^\[Theme\]" "$SDDM_CONF"; then
            sed -i "/^\[Theme\]/a Current=${THEME_NAME}" "$SDDM_CONF"
        else
            echo -e "\n[Theme]\nCurrent=${THEME_NAME}" >> "$SDDM_CONF"
        fi
    fi
else
    # Create new config file
    cat > "$SDDM_CONF" <<EOL
[Theme]
Current=${THEME_NAME}
EOL
fi

echo ""
echo "=========================================="
echo "  Installation Complete!"
echo "=========================================="
echo ""
echo "The theme has been installed successfully."
echo "The theme will be applied on next boot or when SDDM restarts."
echo ""
echo "To apply immediately, restart SDDM:"
echo "  sudo systemctl restart sddm"
echo ""
echo "WARNING: This will log you out of your current session!"
echo ""
echo "To customize the theme, edit:"
echo "  $THEME_DIR/Themes/theme.conf"
echo ""
echo "=========================================="
echo "  Copyright (c) 2026 moau-prog"
echo "  Licensed under GPL-3.0-or-later"
echo "=========================================="
