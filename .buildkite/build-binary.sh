#!/bin/bash
# Build the binary for TARGET_ARCH, cross-compiling if that isn't this
# container's architecture. Leave it in prebuilds/, where node-gyp-build looks.
set -euo pipefail

case "${TARGET_ARCH}" in
    amd64) node_arch=x64 triplet=x86_64-linux-gnu machine=X86-64 ;;
    arm64) node_arch=arm64 triplet=aarch64-linux-gnu machine=AArch64 ;;
    *) echo "Unknown TARGET_ARCH: ${TARGET_ARCH}" >&2; exit 1 ;;
esac

if [ "${TARGET_ARCH}" != "$(dpkg --print-architecture)" ]; then
    export CC="${triplet}-gcc" CXX="${triplet}-g++" AR="${triplet}-ar"
    export PKG_CONFIG_LIBDIR="/usr/lib/${triplet}/pkgconfig:/usr/share/pkgconfig"
fi
export npm_config_arch="${node_arch}"  # for node-gyp
export JOBS="${KX_BUILD_JOBS:-8}"

make

dest="prebuilds/linux-${node_arch}"
rm -rf prebuilds
mkdir -p "${dest}"
"${triplet}-strip" -o "${dest}/mapnik.napi.node" build/Release/mapnik.node
cp build/Release/mapnik_settings.js "${dest}/"

readelf -h "${dest}/mapnik.napi.node" | grep "Machine:.*${machine}"
if [ "${TARGET_ARCH}" = "$(dpkg --print-architecture)" ]; then
    PREBUILDS_ONLY=1 node -e 'console.log(require("./").versions)'
fi
