#!/bin/sh
set -eu

mkdir -p dist
for size in a4 letter tablet; do
  typst compile --font-path ./fonts --input size=$size coding-sheet.typ "dist/forth-coding-sheet-${size}.pdf"
done
