#!/usr/bin/env bash
# Regenerate the (gitignored) Mi Shebeirach selectors: prefer the private
# licensed content when present, else the committed public files.
set -euo pipefail
cd "$(dirname "$0")"
if [ -f typst/content/shared/mi-shebeirach-local.typ ]; then
  printf '#include "mi-shebeirach-local.typ"\n' > typst/content/shared/mi-shebeirach.typ
else
  printf '#include "mi-shebeirach-placeholder.typ"\n' > typst/content/shared/mi-shebeirach.typ
fi
if [ -f typst/content/shared/mi-shebeirach-verses-local.typ ]; then
  printf '#include "mi-shebeirach-verses-local.typ"\n' > typst/content/shared/mi-shebeirach-verses.typ
else
  printf '#include "mi-shebeirach-verses-public.typ"\n' > typst/content/shared/mi-shebeirach-verses.typ
fi
