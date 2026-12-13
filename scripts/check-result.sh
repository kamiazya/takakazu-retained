#!/usr/bin/env bash
# Check one retained result against the takakazu commit it was moved from.
#
# Usage: bash scripts/check-result.sh <name> [<work-dir>]
#
# Reads provenance/<name>.json (the repository, the path of the experiment and the full commit
# SHA of the last revision at which its check passed there), then:
#   1. fetches that commit of the repository into <work-dir> (default: a new temporary directory);
#   2. checks that <name>/ here holds exactly the files of the experiment at that commit
#      (`diff -r` against `git archive` of it; any difference fails);
#   3. runs the experiment's own check.sh inside that tree, unchanged, so that its relative paths
#      to the shared library (../..) and to other experiments resolve as they did there.
# Exit code 0 means every step passed.
set -euo pipefail

name="${1:?usage: check-result.sh <name> [<work-dir>]}"
here="$(cd "$(dirname "$0")/.." && pwd)"
prov="$here/provenance/$name.json"
[ -f "$prov" ] || { echo "no provenance/$name.json" >&2; exit 2; }
[ -d "$here/$name" ] || { echo "no directory $name/" >&2; exit 2; }

read -r repo path rev < <(python3 -I - "$prov" <<'PY'
import json, re, sys
p = json.load(open(sys.argv[1]))
if set(p) != {"repository", "path", "revision", "units"}:
    sys.exit(f"provenance keys {sorted(p)}")
if not re.fullmatch(r"[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+", p["repository"]):
    sys.exit(f"repository {p['repository']!r}")
if not re.fullmatch(r"[0-9a-f]{40}", p["revision"]):
    sys.exit(f"revision {p['revision']!r} is not a full commit SHA")
parts = p["path"].split("/")
if p["path"].startswith("/") or any(x in ("", ".", "..") for x in parts):
    sys.exit(f"path {p['path']!r}")
print(p["repository"], p["path"], p["revision"])
PY
)

work="${2:-$(mktemp -d)}"
mkdir -p "$work"
echo "==> fetch $repo at $rev into $work"
git -C "$work" init -q
git -C "$work" fetch -q --depth 1 "https://github.com/$repo" "$rev"
git -C "$work" checkout -q FETCH_HEAD
[ "$(git -C "$work" rev-parse HEAD)" = "$rev" ] || { echo "fetched the wrong commit" >&2; exit 1; }

# Compares with the files of the commit, not the work tree, so that build outputs placed in the
# tree before this script runs (CI fetches a prebuilt mathlib into the experiment's .lake) are not
# counted.
echo "==> $name/ is identical to $path at $rev"
pristine="$(mktemp -d)"
git -C "$work" archive "$rev" "$path" | tar -x -C "$pristine"
diff -r "$here/$name" "$pristine/$path"

echo "==> $path/check.sh at $rev"
bash "$work/$path/check.sh"
