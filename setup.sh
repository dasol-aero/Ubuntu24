#!/bin/bash
# Ubuntu 24.04 post-install setup
# The numbers match the items in README.md
#   1. Zip files: open them with Archive Manager instead of extracting them
#   2. Hangul and Hanja keys: make right Alt a Hangul key and right Ctrl a Hanja key
#   3. YAML highlighting in gedit: install the fixed yaml.lang
#   4. Clipboard in the terminal: install wl-clipboard and xclip
# Keep yaml.lang in the same folder as this script
# Run as your normal user, not with sudo (sudo is asked only for apt)

set -e

if [ "$EUID" -eq 0 ]; then
    echo "Run this script as your normal user, not with sudo."
    exit 1
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ ! -f "$script_dir/yaml.lang" ]; then
    echo "yaml.lang not found in $script_dir. Keep it next to this script."
    exit 1
fi



echo "Updating the package list"
sudo apt update



# 1. Zip files
echo "[1/4] Zip files: installing Archive Manager and making it the default app"
sudo apt install -y file-roller
xdg-mime default org.gnome.FileRoller.desktop application/zip



# 2. Hangul and Hanja keys
#    Same as the two switches in Tweaks > Keyboard > Additional Layout Options > Korean Hangul/Hanja keys
#    Existing XKB options are kept; only korean:* options are replaced
echo "[2/4] Hangul and Hanja keys: setting right Alt to Hangul and right Ctrl to Hanja"
sudo apt install -y gnome-tweaks
current="$(gsettings get org.gnome.desktop.input-sources xkb-options)"
new="$(python3 -I -c '
import ast, sys
s = sys.argv[1].replace("@as ", "", 1)
opts = [o for o in ast.literal_eval(s) if not o.startswith("korean:")]
opts += ["korean:ralt_hangul", "korean:rctrl_hanja"]
print(str(opts))
' "$current")"
gsettings set org.gnome.desktop.input-sources xkb-options "$new"
echo "      xkb-options: $new"



# 3. YAML highlighting in gedit
#    The fixed yaml.lang goes to the user folder, so the system file is left untouched
echo "[3/4] YAML highlighting in gedit: installing gedit and yaml.lang"
sudo apt install -y gedit
lang_dir="$HOME/.local/share/libgedit-gtksourceview-300/language-specs"
mkdir -p "$lang_dir"
cp "$script_dir/yaml.lang" "$lang_dir/yaml.lang"
echo "      yaml.lang: $lang_dir/yaml.lang"



# 4. Clipboard in the terminal
#    wl-clipboard is for Wayland, xclip is for X11
echo "[4/4] Clipboard in the terminal: installing wl-clipboard and xclip"
sudo apt install -y wl-clipboard xclip



echo "Done. Close all gedit windows and start gedit again to use the new YAML highlighting."
