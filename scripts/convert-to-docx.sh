#!/usr/bin/env bash

set -euo pipefail

if ! command -v pandoc &> /dev/null; then
  echo "Error: pandoc is not installed."
  echo "Please install pandoc first:"
  echo "  Ubuntu/Debian: sudo apt-get install pandoc"
  echo "  macOS: brew install pandoc"
  echo "  Or visit: https://pandoc.org/installing.html"
  exit 1
fi

OUTPUT_DIR="${1:-.}"
mkdir -p "$OUTPUT_DIR"

pandoc \
  --from latex \
  --to docx \
  --output "$OUTPUT_DIR/main.docx" \
  main.tex \
  --table-of-contents \
  --number-sections \
  --listings

echo "✓ Document converted to: $OUTPUT_DIR/main.docx"
