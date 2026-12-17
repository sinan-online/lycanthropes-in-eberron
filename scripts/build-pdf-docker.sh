#!/usr/bin/env bash
# One-off PDF build using the same image as the devcontainer, without
# requiring VS Code to be attached to it. Output lands at
# pdf/lycanthropes-in-eberron.local.pdf --- a gitignored preview copy,
# kept separate from pdf/lycanthropes-in-eberron.pdf, which CI owns and
# commits back to main. Building to the same path as CI causes local
# changes to collide with its commits on the next pull.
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
  bash -c "pdflatex -interaction=nonstopmode -output-directory=pdf -jobname=lycanthropes-in-eberron.local tex/lycanthropes-in-eberron.tex && pdflatex -interaction=nonstopmode -output-directory=pdf -jobname=lycanthropes-in-eberron.local tex/lycanthropes-in-eberron.tex"
