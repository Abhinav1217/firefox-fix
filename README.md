# firefox-162-nova-fix

Source: https://codeberg.org/Abhinav1217/firefox-162-nova-fix. The GitHub repo is a read-only mirror and issue tracker. Submit pull requests on the Codeberg repo only.

Turns off the Firefox Nova redesign on macOS (Firefox 162+), which brings back the compact, less rounded tabs.

Firefox 162 locks `browser.nova.enabled` in `about:config`. Firefox's AutoConfig feature can unlock it. These scripts add the two AutoConfig files to the Firefox app and remove them again.

## What it unlocks

| Pref | What `false` does |
| --- | --- |
| `browser.nova.enabled` | Old tabs and toolbar |
| `browser.newtabpage.activity-stream.nova.enabled` | New Tab page: pill search box, no weather widget |

## Use

1. Quit Firefox (`Cmd+Q`).
2. Run `./apply.sh`.
3. Open Firefox, go to `about:config`, set the prefs above to `false`, and restart.

Your values are saved in your Firefox profile, so you set them once.

## After a Firefox update

An update can replace the app bundle and delete the files. If a padlock shows next to the pref again, quit Firefox and run `./apply.sh`.

## Undo

Quit Firefox and run `./rollback.sh`. It deletes `mozilla.cfg`, `defaults/pref/autoconfig.js` and the empty `defaults` folders. Firefox ships none of these, so the app goes back to exactly how it was.

## Files

- `firefox/defaults/pref/autoconfig.js` → `/Applications/Firefox.app/Contents/Resources/defaults/pref/` (tells Firefox to load `mozilla.cfg`)
- `firefox/mozilla.cfg` → `/Applications/Firefox.app/Contents/Resources/` (unlocks the prefs; Firefox skips its first line)

## Limits

This works only while Firefox still ships the old UI code. Once Mozilla deletes it, the pref does nothing and a `userChrome.css` override is the remaining option.
