#!/bin/sh
# Prints pages of the built site to PDF with headless Chrome:
#   /cv/     -> assets/jesper-rasmussen-cv.pdf
#   /ffcai/  -> assets/ffcai.pdf
# Usage: scripts/build-pdfs.sh [site dir]   (default: _site)
# Run it after `jekyll build`. _plugins/pdfs.rb does this after every build,
# including in the deploy workflow.
# The site is served on a free local port while printing, so root-relative
# links to CSS, fonts and images work.
set -eu
SITE="${1:-_site}"

for c in google-chrome chromium chromium-browser \
         "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"; do
  if command -v "$c" >/dev/null 2>&1 || [ -x "$c" ]; then CHROME="$c"; break; fi
done
: "${CHROME:?Chrome not found}"

PORT=$(python3 -c 'import socket; s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1])')
python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$SITE" >/dev/null 2>&1 &
SERVER=$!
# A fresh Chrome profile per run, so two builds at once (say, jekyll serve and
# a manual build) do not clash over the default one.
PROFILE=$(mktemp -d)
trap 'status=$?; kill "$SERVER" 2>/dev/null; wait "$SERVER" 2>/dev/null || true; rm -rf "$PROFILE"; exit $status' EXIT

tries=0
until curl -fs -o /dev/null "http://127.0.0.1:$PORT/"; do
  tries=$((tries + 1))
  [ "$tries" -lt 100 ] || { echo "Local server did not start" >&2; exit 1; }
  sleep 0.1
done

mkdir -p "$SITE/assets"
print_pdf() {
  "$CHROME" --headless=new --disable-gpu --no-sandbox --no-pdf-header-footer --generate-pdf-document-outline \
    --user-data-dir="$PROFILE" \
    --print-to-pdf="$SITE/assets/$2" "http://127.0.0.1:$PORT$1" 2>/dev/null
  echo "Wrote $SITE/assets/$2"
}

print_pdf /cv/ jesper-rasmussen-cv.pdf
print_pdf /ffcai/ ffcai.pdf
