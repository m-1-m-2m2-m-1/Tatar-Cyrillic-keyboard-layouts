#!/bin/sh
# Installs the X.org layouts. / X.org раскладкаларын урнаштыра.
set -eu
LAYOUTS="mn_tt tt_phonetic tt_frequency zamanalif2"
SRC="$(cd "$(dirname "$0")" && pwd)/xorg"
DEST="${DEST:-/usr/share/X11/xkb/symbols}"

usage() {
  echo "Usage: sudo ./install.sh [install|uninstall]"
  echo "Куллану: урнаштыру (install) яки бетерү (uninstall)"
}

action="${1:-install}"
case "$action" in
  install|uninstall) ;;
  -h|--help) usage; exit 0 ;;
  *) usage; exit 1 ;;
esac

if [ ! -d "$DEST" ]; then
  echo "Directory not found / Папка табылмады: $DEST" >&2; exit 1
fi
if [ ! -w "$DEST" ]; then
  echo "No write access, use sudo / Язу хокукы юк, sudo кулланыгыз" >&2; exit 1
fi

for l in $LAYOUTS; do
  if [ "$action" = install ]; then
    # keep the first original copy / беренче нөсхәне саклый
    if [ -e "$DEST/$l" ] && [ ! -e "$DEST/$l.bak" ]; then cp "$DEST/$l" "$DEST/$l.bak"; fi
    install -m 644 "$SRC/$l" "$DEST/$l"
    echo "Installed / Урнаштырылды: $l"
  else
    if [ -e "$DEST/$l.bak" ]; then mv "$DEST/$l.bak" "$DEST/$l"; else rm -f "$DEST/$l"; fi
    echo "Removed / Бетерелде: $l"
  fi
done

if [ "$action" = install ]; then
  echo 'Enable / Кабызу: setxkbmap -layout "us,tt_frequency" -option grp:alt_shift_toggle'
fi
