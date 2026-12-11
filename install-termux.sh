#!/bin/sh
# Meowtron, minimal install for Termux / Android. Copies only what the game needs
# (no tools, tests, docs, alternate sounds) and makes a tiny launcher. Safe to re-run.
set -e
SRC=$(cd "$(dirname "$0")" && pwd)
APP=${APP:-$HOME/.meowtron}
BIN=${PREFIX:-$HOME/.local}/bin
[ -n "$BASH_VERSION" ] || command -v bash >/dev/null 2>&1 || { echo "Run: pkg install bash"; exit 1; }

mkdir -p "$APP/sounds" "$BIN"
cp -R "$SRC/src" "$SRC/sprites" "$APP/"
cp "$SRC"/sounds/*.wav "$APP/sounds/"
if [ ! -e "$APP/settings.conf" ]; then      # keep your edits on re-install; start light for a phone
  sed -e 's/^radar = on/radar = off/' -e 's/^difficulty = .*/difficulty = easy/' "$SRC/settings.conf" > "$APP/settings.conf"
fi
cat > "$BIN/meowtron" <<L
#!/bin/sh
exec bash "$APP/src/game.sh" "\$@"
L
chmod +x "$BIN/meowtron"

echo "Installed to $APP ($(du -sk "$APP" | cut -f1) KB). Run: meowtron   (add $BIN to PATH if needed)"
command -v play-audio >/dev/null 2>&1 || echo "For sound and music: pkg install play-audio  (then raise the media volume)"
echo "Remove with: rm -rf $APP $BIN/meowtron"
