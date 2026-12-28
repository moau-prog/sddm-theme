#!/bin/bash
# SDDM Theme Preview Script
# This allows you to preview the theme without applying it

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_DIR="$SCRIPT_DIR"

echo "=========================================="
echo "  SDDM Theme - Preview Mode"
echo "=========================================="
echo ""

# Check if theme directory exists
if [ ! -d "$THEME_DIR" ]; then
    echo "Error: Theme directory not found at $THEME_DIR"
    exit 1
fi

# The theme requires the Qt 6 greeter selected by metadata.desktop.
if ! command -v sddm-greeter-qt6 &> /dev/null; then
    echo "Error: the SDDM Qt 6 greeter (sddm-greeter-qt6) was not found"
    echo "Install the Qt 6 greeter and the theme's Qt 6 QML modules first."
    exit 1
fi

echo "Starting theme preview..."
echo "Press Ctrl+C in the terminal to exit preview"
echo ""
echo "Note: This is a preview only - your system remains unchanged"
echo ""
# Match SDDM's default input method while respecting an explicit override.
export QT_IM_MODULE="${QT_IM_MODULE-qtvirtualkeyboard}"
exec sddm-greeter-qt6 --test-mode --theme "$THEME_DIR"
