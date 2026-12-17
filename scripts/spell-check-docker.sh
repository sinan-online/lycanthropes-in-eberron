#!/usr/bin/env bash
# Spell-checks a file using the same container image as the PDF build task.
# Usage: scripts/spell-check-docker.sh <file>
set -euo pipefail
cd "$(dirname "$0")/.."

IMAGE=lycanthropes-eberron-tex
docker build -t "$IMAGE" -f scripts/Dockerfile scripts

FILE="$1"
RELFILE="${FILE#$(pwd)/}"

docker run --rm \
  -v "$(pwd)":/workspace \
  -w /workspace \
  "$IMAGE" \
  bash -c "aspell --lang=en --mode=tex --personal=/workspace/.aspell.en.pws list < '$RELFILE' | sort -u"
