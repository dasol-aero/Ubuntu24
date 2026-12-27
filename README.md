# Ubuntu 24.04 Setup

Fixes for things that changed or broke after moving from Ubuntu 22.04 to 24.04.

Each block can be copied and run as a whole, except item 4: run its examples one line at a time.



## Apply everything at once

```bash
# Applies items 1-4 below
# Run as a normal user, without sudo
git clone https://github.com/dasol-aero/Ubuntu24.git
cd Ubuntu24/
bash setup.sh
```



## 1. Zip files

```bash
# Problem: double-clicking a zip file extracts it immediately
# Cause:   Archive Manager is not installed by default,
#          so Files extracts zip files itself
# Fix:     install Archive Manager
#          and make it the default app for zip files
# Note:    dragging files out of Archive Manager
#          is not supported in 24.04, use the Extract button
sudo apt install -y file-roller
xdg-mime default org.gnome.FileRoller.desktop application/zip
```



## 2. Hangul and Hanja keys

```bash
# Problem: pressing the Hangul key opens the Firefox menu bar
# Cause:   the Hangul key is recognized as right Alt
# Fix:     install GNOME Tweaks, then change the settings below
sudo apt install -y gnome-tweaks

# Tweaks > Keyboard > Additional Layout Options
#        > Korean Hangul/Hanja keys
#   turn on "Make right Alt a Hangul key"
#   turn on "Make right Ctrl a Hanja key"

# If the Hangul key does not switch the input mode:
#   Settings > Keyboard > Input Sources
#            > Korean (Hangul) > Preferences
#   add "Hangul" to the toggle keys
```



## 3. YAML highlighting in gedit

```bash
# Problem: wrong colors for comments with ": ",
#          empty strings, True, .5, ~, |-
# Cause:   bugs in the yaml.lang file used by gedit 46
# Fix:     put the fixed yaml.lang in the user folder
# Note:    run in the repository folder (Ubuntu24/),
#          then close all gedit windows and start gedit again
sudo apt install -y gedit
mkdir -p ~/.local/share/libgedit-gtksourceview-300/language-specs/
cp yaml.lang \
   ~/.local/share/libgedit-gtksourceview-300/language-specs/

# Uninstall (optional)
# rm ~/.local/share/libgedit-gtksourceview-300/language-specs/yaml.lang
```



## 4. Clipboard in the terminal

```bash
# Purpose: copy and paste with terminal commands
# Note:    copied content can be pasted into any app with Ctrl+V,
#          run the examples below one line at a time
sudo apt install -y wl-clipboard xclip
echo $XDG_SESSION_TYPE  # shows wayland or x11

# Wayland
wl-copy "some text"    # copy text
wl-copy < file.txt     # copy file contents
wl-copy < image.png    # copy an image
pwd | wl-copy          # copy command output
wl-paste               # paste to the terminal
wl-paste > file.txt    # paste to a file
wl-paste | grep error  # paste to another command
wl-copy --clear        # clear the clipboard

# X11
echo -n "some text" | xclip -sel clip     # copy text
xclip -sel clip < file.txt                # copy file contents
xclip -sel clip -t image/png < image.png  # copy an image
pwd | xclip -sel clip                     # copy command output
xclip -sel clip -o                        # paste to the terminal
xclip -sel clip -o > file.txt             # paste to a file
xclip -sel clip -o | grep error           # paste to another command
xclip -sel clip < /dev/null               # clear the clipboard
```



## License

`yaml.lang` is based on the file shipped with GtkSourceView (LGPL 2.1 or later, see the file header).
