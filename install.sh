#!/usr/bin/env bash
set -e

THEME_NAME="Jumerly-Bibata-Amber"
VERSION="v1.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_SRC="$SCRIPT_DIR/$THEME_NAME"

if [ ! -d "$THEME_SRC" ]; then
    echo "Error: Could not find '$THEME_NAME' directory next to install.sh."
    exit 1
fi

echo "========================================================"
echo "  Installing $THEME_NAME ($VERSION)"
echo "  Designed for Linux Mint Cinnamon & Linux X11/Wayland"
echo "========================================================"
echo ""
echo "Choose installation scope:"
echo "  1) Current user only (~/.icons) [Recommended]"
echo "  2) System-wide (/usr/share/icons - fixes root/sandboxed apps, requires sudo)"
read -rp "Enter choice [1 or 2]: " CHOICE

case "$CHOICE" in
    2)
        echo "Installing system-wide to /usr/share/icons/$THEME_NAME..."
        sudo rm -rf "/usr/share/icons/$THEME_NAME"
        sudo cp -r "$THEME_SRC" "/usr/share/icons/"
        sudo chmod -R a+rX "/usr/share/icons/$THEME_NAME"
        ;;
    *)
        echo "Installing for current user to ~/.icons/$THEME_NAME..."
        mkdir -p ~/.icons
        rm -rf "$HOME/.icons/$THEME_NAME"
        cp -r "$THEME_SRC" ~/.icons/
        ;;
esac

# Apply automatically across supported Linux desktop environments
if command -v gsettings >/dev/null 2>&1; then
    gsettings set org.cinnamon.desktop.interface cursor-theme "$THEME_NAME" 2>/dev/null || true
    gsettings set org.gnome.desktop.interface cursor-theme "$THEME_NAME" 2>/dev/null || true
    gsettings set org.mate.peripherals-mouse cursor-theme "$THEME_NAME" 2>/dev/null || true
fi

if command -v xfconf-query >/dev/null 2>&1; then
    xfconf-query -c xsettings -p /Gtk/CursorThemeName -s "$THEME_NAME" 2>/dev/null || true
fi

if command -v plasma-apply-cursortheme >/dev/null 2>&1; then
    plasma-apply-cursortheme "$THEME_NAME" 2>/dev/null || true
fi

# Grant Flatpak read access if Flatpak is installed
if command -v flatpak >/dev/null 2>&1; then
    flatpak override --user --filesystem=~/.icons:ro 2>/dev/null || true
    flatpak override --user --filesystem=/usr/share/icons:ro 2>/dev/null || true
fi

echo ""
echo "Done! '$THEME_NAME ($VERSION)' has been installed."
echo "Open your desktop's Themes / Mouse settings to verify, or log out and back in to refresh all apps."
