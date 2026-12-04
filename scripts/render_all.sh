#!/usr/bin/env bash
set -euo pipefail

FORMAT="${1:-revealjs}"
echo "Rendering all BIMA7601 lectures to format: ${FORMAT}..."

for qmd in lectures/*.qmd; do
  echo " -> Rendering ${qmd}"
  quarto render "${qmd}" --to "${FORMAT}"
done

echo "Done!"
