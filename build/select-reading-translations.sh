#!/usr/bin/env bash
# Regenerate the (gitignored) reading-translation selector: prefer the private
# licensed RJPS translations when present, else the committed public excerpts.
# Mirrors select-mi-shebeirach.sh (R-0803-194, 2026-08-11 — WAVE-SH); the
# selector is an #import (not #include) because the caller imports the four
# per-reading functions from it.
set -euo pipefail
cd "$(dirname "$0")"
if [ -f typst/content/rosh-hashanah/reading-translations-local.typ ]; then
  printf '#import "reading-translations-local.typ": *\n' > typst/content/rosh-hashanah/reading-translations.typ
else
  printf '#import "reading-translations-public.typ": *\n' > typst/content/rosh-hashanah/reading-translations.typ
fi
