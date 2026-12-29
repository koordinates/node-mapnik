#!/usr/bin/env bash
set -eu
set -o pipefail

INPUT_PLUGINS=$(pkg-config --variable=plugins_dir libmapnik)

SETTINGS="
var path = require('path');
module.exports.paths = {
    'fonts':         '/usr/share/fonts/truetype',
    'input_plugins': '${INPUT_PLUGINS}',
    'mapnik_index':  '$(which mapnik-index 2>/dev/null || true)',
    'shape_index':   '$(which shapeindex 2>/dev/null || true)'
};
module.exports.env = {
    'ICU_DATA':      '',
    'GDAL_DATA':     '$(pkg-config --variable=datadir gdal 2>/dev/null || echo /usr/share/gdal)',
    'PROJ_LIB':      '$(pkg-config --variable=datadir proj 2>/dev/null || echo /usr/share/proj)'
};
"

mkdir -p ./build/Release
echo "$SETTINGS" > ./build/Release/mapnik_settings.js
