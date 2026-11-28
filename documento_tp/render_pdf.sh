#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_HTML="$SCRIPT_DIR/TP_Fabrica_de_Pastas.html"
OUTPUT_PDF="$SCRIPT_DIR/TP_Fabrica_de_Pastas_Final.pdf"

BROWSER=""
for bin in chromium chromium-browser google-chrome google-chrome-stable; do
  if command -v "$bin" >/dev/null 2>&1; then
    BROWSER="$bin"
    break
  fi
done

if [ -z "$BROWSER" ]; then
  echo "Error: No se encontró Chromium ni Google Chrome instalado en el PATH."
  exit 1
fi

echo "Compilando $INPUT_HTML -> $OUTPUT_PDF usando $BROWSER ..."
"$BROWSER" --headless --disable-gpu --no-pdf-header-footer   --print-to-pdf="$OUTPUT_PDF" "file://$INPUT_HTML"

echo "Listo: $OUTPUT_PDF"
