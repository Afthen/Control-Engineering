#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

SOURCE="subjects/control-engineering/research/francis-turbine-governing/francis-turbine-governing.typ"
PDF="build/control-engineering/research/francis-turbine-governing/pdf/francis-turbine-governing.pdf"
PREVIEWS="build/control-engineering/research/francis-turbine-governing/previews"
TEXT="build/control-engineering/research/francis-turbine-governing/text/francis-turbine-governing.txt"
FONTS="build/control-engineering/research/francis-turbine-governing/text/francis-turbine-governing-fonts.txt"

for tool in typst pdfinfo pdftoppm pdftotext pdffonts; do
  command -v "$tool" >/dev/null 2>&1 || {
    printf 'Required build tool not found: %s\n' "$tool" >&2
    exit 1
  }
done

test -s "$SOURCE"
mkdir -p "$(dirname "$PDF")" "$PREVIEWS" "$(dirname "$TEXT")"

printf '%s\n' "Typst version:"
typst --version
printf '%s\n' "Compiling $SOURCE"
typst compile --root "$ROOT" "$SOURCE" "$PDF"

test -s "$PDF"
pdfinfo "$PDF"
pdftotext -layout "$PDF" "$TEXT"
pdffonts "$PDF" > "$FONTS"

grep -qi 'LibertinusSerif' "$FONTS" || {
  echo "The rendered PDF does not contain Typst's default Libertinus Serif font." >&2
  exit 1
}
if grep -Eqi 'Roboto|Arial|Helvetica' "$FONTS"; then
  echo "The rendered PDF unexpectedly uses a non-default font." >&2
  exit 1
fi

for section in Introduction Objectives 'System Description' 'Control Engineering Principles' 'Practical Application' 'Conclusion and Recommendations' References; do
  grep -Fqi "$section" "$TEXT" || {
    printf 'Required section missing from extracted PDF text: %s\n' "$section" >&2
    exit 1
  }
done

NORMALIZED_TEXT="$(mktemp)"
trap 'rm -f "$NORMALIZED_TEXT"' EXIT
tr -d '[:space:]' < "$TEXT" > "$NORMALIZED_TEXT"
grep -Fq '10.1016/j.ymssp.2011.05.012' "$NORMALIZED_TEXT"
grep -Fq '10.3389/fenrg.2024.1464722' "$NORMALIZED_TEXT"

rm -f "$PREVIEWS"/page-*.png
pdftoppm -png -r 120 "$PDF" "$PREVIEWS/page"

PAGE_COUNT="$(pdfinfo "$PDF" | awk '/^Pages:/ {print $2}')"
PREVIEW_COUNT="$(find "$PREVIEWS" -maxdepth 1 -type f -name 'page-*.png' | wc -l | tr -d ' ')"
test "$PAGE_COUNT" -gt 0
test "$PAGE_COUNT" -eq "$PREVIEW_COUNT"

printf 'Build passed: %s pages, %s page previews.\n' "$PAGE_COUNT" "$PREVIEW_COUNT"
printf 'PDF: %s\nText extraction: %s\nFont report: %s\nPreviews: %s\n' "$PDF" "$TEXT" "$FONTS" "$PREVIEWS"
