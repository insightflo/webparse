#!/bin/zsh
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "usage: $0 <image-or-pdf-path> [output-dir]" >&2
  exit 2
fi

OCR_REPO="${OCR_REPO:-$HOME/Projects/ocr-hybrid-mvp}"

INPUT_PATH="$1"
OUTPUT_DIR="${2:-$OCR_REPO/output/glmocr}"

cd "$OCR_REPO"
mkdir -p "$OUTPUT_DIR"

source .venv-sdk/bin/activate

exec glmocr parse "$INPUT_PATH" \
  --config "$OCR_REPO/configs/glmocr-mlx-local.yaml" \
  --output "$OUTPUT_DIR"
