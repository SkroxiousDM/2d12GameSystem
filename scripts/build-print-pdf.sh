#!/usr/bin/env bash
# Build the print-friendly core rulebook: greyscale, white paper, duplex
# margins (wide inside margin), chapters opening on right-hand pages.
#
#   scripts/build-print-pdf.sh [us-letter|a4] [output.pdf] [font-path]
#
# Needs Typst 0.15 and ImageMagick (convert or magick). Run from anywhere.
set -euo pipefail
cd "$(dirname "$0")/.."

PAPER="${1:-us-letter}"
OUT="${2:-pdf/the-2d12-system-v2-core-rulebook-print.pdf}"
FONT_PATH="${3:-}"

case "$PAPER" in us-letter|a4) ;; *) echo "paper must be us-letter or a4" >&2; exit 2;; esac

if command -v magick >/dev/null 2>&1; then IM=(magick); else IM=(convert); fi

# Greyscale copies of the playbook art. Lifts the parchment tint so the
# pictures use little toner. Source art is never modified.
SRC=docs/2d12System/art
DST=build/print-art
rm -rf "$DST"
find "$SRC" -type f \( -iname '*.jpg' -o -iname '*.png' \) | while read -r f; do
  rel="${f#"$SRC"/}"
  mkdir -p "$DST/$(dirname "$rel")"
  "${IM[@]}" "$f" -colorspace Gray -level 6%,100% -quality 85 "$DST/$rel"
done

mkdir -p "$(dirname "$OUT")"
ARGS=(compile --root . --input print=true --input "paper=$PAPER")
[ -n "$FONT_PATH" ] && ARGS+=(--font-path "$FONT_PATH")
typst "${ARGS[@]}" docs/2d12System/the-2d12-system-v2-core-rulebook.typ "$OUT"
echo "Wrote $OUT"
