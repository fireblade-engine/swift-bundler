#!/usr/bin/env bash
# Checks out the upstream pinned in upstream.json into .upstream/src (shallow) and applies Patches/ in order.
set -euo pipefail
repository=$(jq -r .repository upstream.json)
tag=$(jq -r .tag upstream.json)
root=$(pwd)
rm -rf .upstream/src && mkdir -p .upstream/src
git -C .upstream/src init -q
git -C .upstream/src fetch -q --depth 1 "$repository" "refs/tags/$tag:refs/tags/$tag"
git -C .upstream/src checkout -q "$tag"
for patch in "$root"/Patches/*.patch; do
  git -C .upstream/src apply --whitespace=nowarn "$patch"
done
