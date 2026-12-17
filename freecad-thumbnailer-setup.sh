#!/usr/bin/env bash
set -eu
umask 022

# Check root user
if [ "$(id -u)" -ne 0 ]; then
  echo "Error: This script must be run as root (try using sudo)." >&2
  exit 1
fi

# Create temporary directory
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Download Python script and icon from GitHub
curl -fsSL https://raw.githubusercontent.com/FreeCAD/FreeCAD/refs/heads/main/src/Tools/freecad-thumbnailer.in -o "$TMP_DIR"/freecad-thumbnailer
curl -fsSL https://raw.githubusercontent.com/FreeCAD/FreeCAD/refs/heads/main/src/Gui/Icons/freecad-icon-48.png -o "$TMP_DIR"/freecad-icon-48.png

# Create announcer for Python script
cat << 'EOF' > "$TMP_DIR"/freecad.thumbnailer
[Thumbnailer Entry]
TryExec=freecad-thumbnailer
Exec=freecad-thumbnailer -s %s %i %o
MimeType=application/x-extension-fcstd;
EOF

# Make sure directories exist
mkdir -p /usr/share/icons/hicolor/48x48/apps/
mkdir -p /usr/share/thumbnailers

# Copy files into '/usr' directory
cp "$TMP_DIR"/freecad-thumbnailer /usr/bin
cp "$TMP_DIR"/freecad-icon-48.png /usr/share/icons/hicolor/48x48/apps/org.freecad.FreeCAD.png
cp "$TMP_DIR"/freecad.thumbnailer /usr/share/thumbnailers

# Set permissions for Python script
chmod 755 /usr/bin/freecad-thumbnailer

# Kill file manager processes if running (KDE Dolphin / GNOME Files)
if pgrep -x dolphin >/dev/null; then
  pkill -x dolphin
fi

if pgrep -x nautilus >/dev/null; then
  pkill -x nautilus
fi

# Update mime-type database
update-mime-database /usr/share/mime

cat << 'EOF'
FreeCAD thumbnailer setup complete!

KDE Dolphin:
  Open Dolphin and go to: Configure Dolphin → Interface → Previews,
  then select 'FreeCAD document files'.

GNOME Files (Nautilus):
  Thumbnails are enabled automatically (ensure Preferences → Performance → Show Thumbnails is enabled).
  If thumbnails do not appear for previously viewed folders, clear cached thumbnail failures as your regular user:
    rm -rf ~/.cache/thumbnails/fail

Note: For existing .FCStd files, you may need to enable thumbnail saving in FreeCAD.
Open FreeCAD and go to Edit → Preferences → Document, then select 'Save thumbnail into project file when saving document'.
EOF
