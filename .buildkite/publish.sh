#!/bin/bash
# Upload the npm package to a public bucket. Apps install it by URL, so there's no
# npm token to renew.
set -euo pipefail

BUCKET="kx-public-node-binaries-2"
tarball="koordinates-mapnik-4.99.${BUILDKITE_BUILD_NUMBER}.tgz"

# Apps pin the URL, so never replace a published version.
aws s3api put-object --region ap-southeast-2 --bucket "$BUCKET" \
    --key "node-mapnik/${tarball}" --body "$tarball" \
    --content-type application/gzip --if-none-match '*'

echo "+++ Published https://${BUCKET}.s3.ap-southeast-2.amazonaws.com/node-mapnik/${tarball}"
