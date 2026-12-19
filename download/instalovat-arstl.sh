#!/usr/bin/env bash
# Instalace ARSTL Desktop (Ubuntu/Linux). Stáhne zdrojové kódy z webu ke stažení, ověří SHA-256
# a nainstaluje je do vlastního prostředí v ~/.local/share/arstl-app (nic systémového se nemění kromě balíčků níže).
set -euo pipefail
BASE="${ARSTL_BASE:-https://makeower2.github.io/homecam-download/download}"
APP="$HOME/.local/share/arstl-app"; BIN="$HOME/.local/bin"; DESK="$HOME/.local/share/applications"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

if [ -z "${ARSTL_SKIP_APT:-}" ] && command -v apt-get >/dev/null; then
  echo "1/4 Systémové balíčky (vyžaduje heslo správce)…"
  sudo apt-get update -qq || true
  sudo apt-get install -y -qq python3 python3-venv python3-pip adb libxcb-cursor0 libxcb-xinerama0 libegl1 libgl1 \
       libxkbcommon0 libfontconfig1 libdbus-1-3 || echo "  (některé balíčky se nepodařilo nainstalovat)"
fi

echo "2/4 Stahuji ARSTL Desktop…"
curl -fL --progress-bar "$BASE/arstl-desktop-src.zip" -o "$TMP/src.zip"
curl -fsSL "$BASE/SHA256SUMS.txt" -o "$TMP/sums"
want="$(grep ' arstl-desktop-src.zip$' "$TMP/sums" | cut -d' ' -f1)"
have="$(sha256sum "$TMP/src.zip" | cut -d' ' -f1)"
[ -n "$want" ] && [ "$want" = "$have" ] || { echo "CHYBA: kontrolní součet nesouhlasí – instalace přerušena."; exit 1; }

echo "3/4 Vytvářím prostředí a instaluji knihovny (několik minut, stahuje se asi 300 MB)…"
rm -rf "$APP/src"; mkdir -p "$APP/src" "$BIN" "$DESK"
python3 - "$TMP/src.zip" "$APP/src" <<'PY'
import sys, zipfile
zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])
PY
[ -x "$APP/venv/bin/python" ] || python3 -m venv "$APP/venv"
"$APP/venv/bin/python" -m pip install -q --upgrade pip
"$APP/venv/bin/python" -m pip install -q -r "$APP/src/requirements.txt"

echo "4/4 Zástupce v nabídce aplikací…"
cat > "$BIN/arstl" <<L
#!/usr/bin/env bash
cd "$APP/src" && exec "$APP/venv/bin/python" -m arstl.desktop.gui "\$@"
L
chmod +x "$BIN/arstl"
cat > "$DESK/arstl.desktop" <<D
[Desktop Entry]
Type=Application
Name=ARSTL
Comment=Android Remote Control & Security Testing Lab
Exec=$BIN/arstl
Terminal=false
Categories=Development;Security;
D
update-desktop-database "$DESK" 2>/dev/null || true
echo; echo "Hotovo. Spusťte z nabídky aplikací 'ARSTL' nebo příkazem: $BIN/arstl"
