#!/bin/bash
# Pack the npm package with both architectures' binaries.
set -euo pipefail

for arch in x64 arm64; do
    test -s "prebuilds/linux-${arch}/mapnik.napi.node"
    test -s "prebuilds/linux-${arch}/mapnik_settings.js"
done

rm -f ./*.tgz
npm version --no-git-tag-version --allow-same-version "4.99.${BUILDKITE_BUILD_NUMBER}"
npm pack
