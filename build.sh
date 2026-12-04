#!/usr/bin/env bash
set -euo pipefail

sed -i "1s/Updated [0-9-]*/Updated $(date +%Y-%m-%d)/" cheatsheet.md

pandoc cheatsheet.md -f gfm -t html5 |
  SOURCE_DATE_EPOCH=0 PYTHONHASHSEED=0 \
    weasyprint -e utf-8 - cheatsheet.pdf

pdftoppm -png -r 150 cheatsheet.pdf page
