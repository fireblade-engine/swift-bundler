#!/usr/bin/env bash
# Builds swift-bundler for Linux x86_64 with the static Swift stdlib, so it runs without a matching Swift runtime.
set -euo pipefail
name=swift-bundler; out=$(pwd)/build/${name}_Linux; triple=x86_64-unknown-linux-gnu
bash Scripts/fetch-upstream.sh
cd .upstream/src
swift build -c release --static-swift-stdlib --product "$name"
mkdir -p "$out/$triple"
cp "$(swift build -c release --static-swift-stdlib --show-bin-path)/$name" "$out/$triple/$name"
strip "$out/$triple/$name"
