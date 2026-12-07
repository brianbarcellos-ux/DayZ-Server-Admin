#!/usr/bin/env bash
# Builds dist/DayZ-Server-Admin-x86_64.AppImage on any 64-bit Linux with internet.
# It bundles a portable Python (python-build-standalone, works on glibc 2.17+) with paramiko and the panel,
# so the AppImage runs on almost every Linux: Ubuntu, Mint, Debian, Fedora, Arch, SteamOS.
# Usage:  bash build_appimage.sh        (nothing is installed system-wide; everything goes into ./appimage-build)
set -euo pipefail
cd "$(dirname "$0")"
HERE="$(pwd)"
WORK="$HERE/appimage-build"; APPDIR="$WORK/AppDir"; OUT="$HERE/dist/DayZ-Server-Admin-x86_64.AppImage"
PYVER="${PYVER:-3.12}"
say(){ printf '\n== %s\n' "$*"; }
need(){ command -v "$1" >/dev/null || { echo "Missing: $1. Install it first (for example: sudo apt install $2)"; exit 1; }; }
need curl curl; need tar tar; need python3 python3; need file file

[ "$(uname -m)" = "x86_64" ] || { echo "This script builds the x86_64 AppImage; run it on a 64-bit Intel/AMD Linux."; exit 1; }
[ -f dayz_server_panel.py ] || { echo "dayz_server_panel.py is missing next to this script."; exit 1; }

rm -rf "$APPDIR"; mkdir -p "$APPDIR/usr" "$WORK" "$HERE/dist"

say "1/5 Portable Python $PYVER (python-build-standalone)"
PYURL="$(curl -fsSL https://api.github.com/repos/astral-sh/python-build-standalone/releases/latest | python3 -c '
import json,sys,re
v=sys.argv[1]; a=json.load(sys.stdin)["assets"]
ok=[x["browser_download_url"] for x in a if re.match(r"cpython-%s\.\d+\+\d+-x86_64-unknown-linux-gnu-install_only\.tar\.gz$" % re.escape(v), x["name"])]
print(ok[0] if ok else "")' "$PYVER")"
[ -n "$PYURL" ] || { echo "Could not find a Python $PYVER download on GitHub."; exit 1; }
echo "$PYURL"
[ -f "$WORK/python.tar.gz" ] && [ "$(cat "$WORK/python.url" 2>/dev/null)" = "$PYURL" ] || { curl -fL --progress-bar -o "$WORK/python.tar.gz" "$PYURL"; echo "$PYURL" > "$WORK/python.url"; }
tar -xzf "$WORK/python.tar.gz" -C "$APPDIR/usr"          # gives AppDir/usr/python
PY="$APPDIR/usr/python/bin/python3"
"$PY" --version

say "2/5 paramiko (SSH) into the bundled Python"
"$PY" -m pip install --quiet --no-warn-script-location --disable-pip-version-check paramiko
"$PY" -c "import paramiko; print('paramiko', paramiko.__version__)"
# smaller: drop tests, caches, tkinter, idle
rm -rf "$APPDIR/usr/python/lib/python$PYVER/test" "$APPDIR/usr/python/lib/python$PYVER/idlelib" "$APPDIR/usr/python/lib/python$PYVER/tkinter" "$APPDIR/usr/python/lib/python$PYVER/turtledemo"
find "$APPDIR/usr/python" -name "__pycache__" -type d -prune -exec rm -rf {} +

say "3/5 The panel, icon and menu entry"
mkdir -p "$APPDIR/usr/app" "$APPDIR/usr/share/applications" "$APPDIR/usr/share/icons/hicolor/256x256/apps"
cp dayz_server_panel.py "$APPDIR/usr/app/"
[ -f README_friend.txt ] && cp README_friend.txt "$APPDIR/usr/app/README.txt"
cp icon/dayz_server_admin_256.png "$APPDIR/dayz-server-admin.png"
cp icon/dayz_server_admin_256.png "$APPDIR/usr/share/icons/hicolor/256x256/apps/dayz-server-admin.png"
cat > "$APPDIR/dayz-server-admin.desktop" <<'DESK'
[Desktop Entry]
Type=Application
Name=DayZ Server Admin
GenericName=DayZ server manager
Comment=Set up and run your own DayZ server
Exec=AppRun
Icon=dayz-server-admin
Terminal=true
Categories=Game;Utility;
Keywords=dayz;server;steam;
DESK
cp "$APPDIR/dayz-server-admin.desktop" "$APPDIR/usr/share/applications/"
cat > "$APPDIR/AppRun" <<'RUN'
#!/bin/sh
# DayZ Server Admin: starts the panel with the bundled Python. Closing this window stops the panel.
HERE="$(dirname "$(readlink -f "$0")")"
unset PYTHONHOME PYTHONPATH
echo "DayZ Server Admin is starting... (closing this window stops it)"
exec "$HERE/usr/python/bin/python3" -I "$HERE/usr/app/dayz_server_panel.py" "$@"
RUN
chmod +x "$APPDIR/AppRun"
"$PY" -I -c "import ast; ast.parse(open('$APPDIR/usr/app/dayz_server_panel.py', encoding='utf-8').read()); print('panel file OK')"

say "4/5 appimagetool"
TOOL="$WORK/appimagetool-x86_64.AppImage"
[ -x "$TOOL" ] || { curl -fL --progress-bar -o "$TOOL" https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage; chmod +x "$TOOL"; }

say "5/5 Making the AppImage"
rm -f "$OUT"
ARCH=x86_64 APPIMAGE_EXTRACT_AND_RUN=1 "$TOOL" --no-appstream "$APPDIR" "$OUT"
chmod +x "$OUT"
ls -la "$OUT"; file "$OUT" | cut -c1-160
echo
echo "APPIMAGE OK: $OUT"
