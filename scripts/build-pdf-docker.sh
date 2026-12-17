#!/usr/bin/env bash
# One-off PDF build using the same image as the devcontainer, without
# requiring VS Code to be attached to it. Output lands at pdf/lycanthropes-in-eberron.pdf.
set -euo pipefail
cd "$(dirname "$0")/.."

IMAGE=lycanthropes-eberron-tex
docker build -t "$IMAGE" -f scripts/Dockerfile scripts

mkdir -p pdf
docker run --rm \
  -v "$(pwd)":/workspace \
  -w /workspace \
  -e TEXINPUTS=".:/workspace/classes//:" \
  "$IMAGE" \
  bash -c "pdflatex -interaction=nonstopmode -output-directory=pdf tex/lycanthropes-in-eberron.tex && pdflatex -interaction=nonstopmode -output-directory=pdf tex/lycanthropes-in-eberron.tex"
