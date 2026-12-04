#!/bin/sh
# Playbook Studio - installazione su Mac con un comando:
#
#   curl -fsSL https://raw.githubusercontent.com/mavPoltro/playbook-studio-releases/main/installa.sh | sh
#
# Scarica l'ultima versione giusta per il tuo Mac (Apple Silicon o Intel), la copia in Applicazioni
# e la apre. Scaricata dal Terminale, l'app non riceve il blocco "sviluppatore non identificato".
set -e

REPO="mavPoltro/playbook-studio-releases"
APP="PlaybookStudio.app"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "Questo script è per Mac. Per Windows scarica il file .exe da https://github.com/$REPO/releases/latest"
  exit 1
fi

# chip Apple (M1, M2...) anche se il Terminale gira con Rosetta
if [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = "1" ]; then
  ARCH="AppleSilicon"; NOME="chip Apple"
else
  ARCH="Intel"; NOME="processore Intel"
fi
URL="https://github.com/$REPO/releases/latest/download/PlaybookStudio-$ARCH.zip"

if pgrep -x PlaybookStudio >/dev/null 2>&1; then
  echo "Playbook Studio è aperto: chiudilo (salvando il lavoro) e rilancia il comando."
  exit 1
fi

# cartella Applicazioni (quella personale se quella di sistema non è scrivibile)
DEST="/Applications"
if [ ! -w "$DEST" ]; then
  DEST="$HOME/Applications"
  mkdir -p "$DEST"
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Scarico Playbook Studio per Mac con $NOME..."
curl -fL --progress-bar -o "$TMP/app.zip" "$URL"

echo "Installo in $DEST..."
ditto -x -k "$TMP/app.zip" "$TMP/app"
rm -rf "$DEST/$APP"
ditto "$TMP/app/$APP" "$DEST/$APP"
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

echo "Fatto! Apro Playbook Studio."
open "$DEST/$APP"
