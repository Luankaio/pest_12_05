#!/usr/bin/env bash
# Compila latex/slides.tex -> slides.pdf
# Uso: ./compile.sh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LATEX_DIR="$ROOT_DIR/latex"
MAIN_TEX="slides.tex"
OUTPUT_BASENAME="${MAIN_TEX%.tex}"

if [[ ! -f "$LATEX_DIR/$MAIN_TEX" ]]; then
  echo "Arquivo não encontrado: $LATEX_DIR/$MAIN_TEX" >&2
  exit 1
fi

echo "Compilando $LATEX_DIR/$MAIN_TEX..."
cd "$LATEX_DIR"
pdflatex -interaction=nonstopmode -output-directory="$ROOT_DIR" "$MAIN_TEX" > /dev/null
pdflatex -interaction=nonstopmode -output-directory="$ROOT_DIR" "$MAIN_TEX" > /dev/null

rm -f \
  "$ROOT_DIR/$OUTPUT_BASENAME.aux" \
  "$ROOT_DIR/$OUTPUT_BASENAME.log" \
  "$ROOT_DIR/$OUTPUT_BASENAME.nav" \
  "$ROOT_DIR/$OUTPUT_BASENAME.out" \
  "$ROOT_DIR/$OUTPUT_BASENAME.snm" \
  "$ROOT_DIR/$OUTPUT_BASENAME.toc"

echo "✓ $ROOT_DIR/$OUTPUT_BASENAME.pdf gerado"
