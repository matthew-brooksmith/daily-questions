#!/bin/bash
# Usage: bash make_pdf.sh input.md output.pdf
# Markdown with $...$ / $$...$$ LaTeX -> PDF via pandoc + pdflatex (standard Computer Modern / Latin Modern).
# Installs TeX Live on first use if the container lacks it.
set -euo pipefail
IN="$1"; OUT="$2"
if ! command -v pdflatex >/dev/null; then
  DEBIAN_FRONTEND=noninteractive apt-get update -qq >/dev/null 2>&1 || true
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends texlive-latex-recommended texlive-latex-extra lmodern >/dev/null
fi
pandoc "$IN" --pdf-engine=pdflatex -V fontsize=11pt -V geometry:a4paper,margin=2.2cm \
  -V colorlinks=true -V urlcolor=blue -V linkcolor=blue -V pagestyle=empty -o "$OUT"
