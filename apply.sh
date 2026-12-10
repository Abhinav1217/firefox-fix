#!/bin/sh
# Copies the AutoConfig files into Firefox. Re-run after every Firefox update.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
R=/Applications/Firefox.app/Contents/Resources
if pgrep -x firefox >/dev/null; then echo "Quit Firefox first (Cmd+Q)."; exit 1; fi
mkdir -p "$R/defaults/pref"
cp "$HERE/firefox/defaults/pref/autoconfig.js" "$R/defaults/pref/autoconfig.js"
cp "$HERE/firefox/mozilla.cfg" "$R/mozilla.cfg"
echo "Applied. Open Firefox, set the prefs in about:config, then restart."
