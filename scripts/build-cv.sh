#!/bin/sh
# Prints the CV page (/cv/) to a PDF with headless Chrome.
# Usage: scripts/build-cv.sh [site dir]   (default: _site)
# Run it after `jekyll build`. The deploy workflow does this on every push.
set -eu
SITE="${1:-_site}"
OUT="$SITE/assets/jesper-rasmussen-cv.pdf"

for c in google-chrome chromium chromium-browser \
         "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"; do
  if command -v "$c" >/dev/null 2>&1 || [ -x "$c" ]; then CHROME="$c"; break; fi
done
: "${CHROME:?Chrome not found}"

mkdir -p "$(dirname "$OUT")"
"$CHROME" --headless=new --disable-gpu --no-sandbox --no-pdf-header-footer \
  --print-to-pdf="$OUT" "file://$(cd "$SITE" && pwd)/cv/index.html" 2>/dev/null
echo "Wrote $OUT"
