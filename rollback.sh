#!/bin/sh
# Removes only the files apply.sh added. Firefox ships none of them.
R=/Applications/Firefox.app/Contents/Resources
if pgrep -x firefox >/dev/null; then echo "Quit Firefox first (Cmd+Q)."; exit 1; fi
rm -f "$R/mozilla.cfg" "$R/defaults/pref/autoconfig.js"
rmdir "$R/defaults/pref" "$R/defaults" 2>/dev/null
echo "Rolled back. The prefs are locked again on next launch."
