#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

command -v typst >/dev/null || { echo "Typst is required but was not found on PATH." >&2; exit 1; }
command -v pdfinfo >/dev/null || { echo "pdfinfo (Poppler) is required but was not found on PATH." >&2; exit 1; }
command -v pdftotext >/dev/null || { echo "pdftotext (Poppler) is required but was not found on PATH." >&2; exit 1; }
command -v pdffonts >/dev/null || { echo "pdffonts (Poppler) is required but was not found on PATH." >&2; exit 1; }
command -v pdftoppm >/dev/null || { echo "pdftoppm (Poppler) is required but was not found on PATH." >&2; exit 1; }

typst fonts | grep -Fx 'Libertinus Serif' >/dev/null || {
  echo "Required font family Libertinus Serif is unavailable to Typst." >&2
  exit 1
}

for n in 1 2 3 4 5 6 7; do
  id="experiment-${n}"
  source="subjects/me-lab-2/assignments/${id}/source/${id}.typ"
  output="build/me-lab-2/assignments/${id}"
  pdf="${output}/pdf/${id}.pdf"
  previews="${output}/previews"
  text="${output}/text/${id}.txt"
  fonts="${output}/text/${id}-fonts.txt"
  metadata="${output}/text/${id}-pdfinfo.txt"

  test -s "$source" || { echo "Missing source: $source" >&2; exit 1; }
  if grep -Eq '\\]\\(https?://' "$source"; then
    echo "$id contains Markdown-style links; use native Typst link syntax." >&2
    exit 1
  fi
  mkdir -p "$(dirname "$pdf")" "$previews" "$(dirname "$text")"
  rm -f "$previews"/page-*.png

  echo "Compiling $id"
  typst compile --root . "$source" "$pdf"
  test -s "$pdf"
  pdfinfo "$pdf" > "$metadata"
  pdftotext -layout "$pdf" "$text"
  pdffonts "$pdf" > "$fonts"
  pdftoppm -png -r 120 "$pdf" "$previews/page"

  grep -qi 'LibertinusSerif' "$fonts" || {
    echo "$id does not embed the expected Libertinus Serif family." >&2
    exit 1
  }

  pages="$(awk '/^Pages:/ {print $2}' "$metadata")"
  previews_count="$(find "$previews" -maxdepth 1 -type f -name 'page-*.png' | wc -l)"
  test "$pages" -eq "$previews_count" || {
    echo "$id page count ($pages) does not match preview count ($previews_count)." >&2
    exit 1
  }

  grep -Fqi "Experiment ${n}" "$text" || {
    echo "Experiment number missing from rendered PDF text: $id" >&2
    exit 1
  }

  echo "Built $id: $pages pages."
done
