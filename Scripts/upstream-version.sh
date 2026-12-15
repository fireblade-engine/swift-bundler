#!/usr/bin/env bash
# Prints the upstream MAJOR.MINOR.PATCH of the pinned tag (v3.1.0 gives 3.1.0).
set -euo pipefail
tag=$(jq -r .tag "$(dirname "${BASH_SOURCE[0]}")/../upstream.json")
[[ "$tag" =~ ^v?([0-9]+\.[0-9]+(\.[0-9]+)?)$ ]] || { echo "error: tag '$tag' is not a version" >&2; exit 1; }
echo "${BASH_REMATCH[1]}"
