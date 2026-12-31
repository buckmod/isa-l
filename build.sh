#!/usr/bin/env bash
set -euo pipefail

src=$(realpath "$1")
out=$(realpath "$2")
CC=$(realpath -s "$(command -v "$3")")
AR=$(realpath -s "$(command -v "$4")")
export CC AR
shift 4
cd "$BUCK_SCRATCH_PATH"
cp -R "$src/." .
chmod -R u+w .
# Upstream chooses SIMD objects and generates the public umbrella header.
autoreconf -fi
CFLAGS="-O2 -fPIC $*" ./configure --disable-programs --with-pic
make -j4 isa-l.h libisal.la
make install-nobase_includeHEADERS install-pkgincludeHEADERS includedir="$out/include"
cp .libs/libisal.a .libs/libisal.so.2 "$out/"
