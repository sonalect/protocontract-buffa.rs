#!/usr/bin/env bash
# Writes into every workflow the sha256 of the mise release its MISE_VERSION
# names, from that release's SHASUMS256.txt:
#   - `mise_sha256:` of a matrix entry, for the asset its `mise:` line names;
#   - `MISE_SHA256:`, for linux-x64.
# On a current tree it changes nothing. Run from the repository root.
set -euo pipefail

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for workflow in .github/workflows/*.yml; do
  version="$(sed -n 's/^ *MISE_VERSION: *\([0-9.]*\) *$/\1/p' "$workflow")"
  [[ -n "$version" ]] || continue
  sums="$tmp/$version"
  if [[ ! -f "$sums" ]]; then
    curl -fsSL -o "$sums" \
      "https://github.com/jdx/mise/releases/download/v${version}/SHASUMS256.txt"
  fi
  awk -v version="$version" '
    # The first file: "<sha256>  ./<asset>" of the release.
    NR == FNR { name = $2; sub(/^\.\//, "", name); sum[name] = $1; next }
    function of(platform,    asset) {
      asset = "mise-v" version "-" platform
      if (!(asset in sum)) {
        print "no checksum of " asset > "/dev/stderr"
        failed = 1
        exit 1
      }
      return sum[asset]
    }
    /^ *mise: / { platform = $2 }
    /^ *mise_sha256: / { sub(/[0-9a-f]+$/, of(platform)) }
    /^ *MISE_SHA256: / { sub(/[0-9a-f]+$/, of("linux-x64")) }
    { print }
    END { if (failed) exit 1 }
  ' "$sums" "$workflow" > "$tmp/workflow"
  cat "$tmp/workflow" > "$workflow"
done
