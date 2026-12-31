#!/usr/bin/env bash
# Check every skill. Run before opening a pull request.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL $*"; fail=1; }
for f in plugins/*/skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  name=$(sed -n '2,5s/^name: //p' "$f")
  desc=$(sed -n '2,5s/^description: //p' "$f")
  [ "$name" = "$dir" ] || err "$f: name must be $dir"
  [ -n "$desc" ] && [ "${#desc}" -le 60 ] || err "$f: description is ${#desc} characters (1 to 60)"
  [ "$(wc -l < "$f")" -le 40 ] || err "$f: over 40 lines"
  while read -r ref; do
    [ -f "$(dirname "$f")/$ref" ] || err "$f: missing $ref"
  done < <(grep -o 'references/[a-z-]*\.md' "$f" | sort -u)
done
# With a fixed version, Claude Code never sees later changes.
grep -rn '"version"' --include=plugin.json . && err "remove the version above"
python3 -m json.tool .claude-plugin/marketplace.json >/dev/null || err "marketplace.json is not valid JSON"
[ ! -d plugins/kybrain ] || python3 -m json.tool plugins/kybrain/.mcp.json >/dev/null || err "kybrain .mcp.json is not valid JSON"
[ ! -e plugins/kybrain/plugin.json ] || err "plugins/kybrain/plugin.json makes Codex ignore .mcp.json"
[ "$fail" = 0 ] && echo "OK: $(ls -d plugins/*/skills/*/ | wc -l) skills"
exit "$fail"
