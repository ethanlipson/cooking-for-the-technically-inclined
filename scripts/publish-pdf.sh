#!/bin/sh
# Builds the book and copies a compressed PDF into the website.
#   scripts/publish-pdf.sh [SITE_DIR]
# Photos are downsampled to ~150 dpi (Ghostscript /ebook), taking ~20 MB down to under 1 MB.
set -e
cd "$(dirname "$0")/.."
SITE="${1:-$HOME/Dropbox/js/programs/ethanlipson-com}"
OUT="$SITE/public/cooking-for-the-technically-inclined.pdf"
typst compile --input draft=false main.typ main.pdf
gs -q -sDEVICE=pdfwrite -dPDFSETTINGS=/ebook -dNOPAUSE -dBATCH -sOutputFile="$OUT" main.pdf
echo "Wrote $OUT ($(du -h "$OUT" | cut -f1))"
