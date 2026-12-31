#!/usr/bin/env bash
# Make one zip per skill in dist/, for apps where you upload skills by hand.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir dist
for s in plugins/*/skills/*/; do
  python3 -c "import shutil,sys;n=sys.argv[1];shutil.make_archive('dist/'+n,'zip',sys.argv[2],n)" "$(basename "$s")" "$(dirname "$s")"
done
ls dist
