#!/bin/bash
set -euo pipefail
work=$(mktemp -d)
cd "$work"
R=/p/homework002-resource/benchmarks/real
dest=$1
mkdir -p "$dest"
for pkg in cmark expat lua; do tar xzf "$R/$pkg.tgz"; done
ccflags="-O2 -fno-pie -fno-jump-tables -fno-reorder-blocks-and-partition"
ldflags="-no-pie -Wl,--emit-relocs -fuse-ld=lld"
cfg=(-G Ninja -DCMAKE_C_COMPILER=gcc "-DCMAKE_C_FLAGS=$ccflags" "-DCMAKE_EXE_LINKER_FLAGS=$ldflags")
cmake -S cmark-0.31.1 -B md "${cfg[@]}" -DCMARK_SHARED=OFF -DCMARK_TESTS=OFF
ninja -C md -j6
cp md/src/cmark "$dest/cmark"
cp cmark-0.31.1/COPYING "$dest/CMARK-LICENSE.txt"
cp cmark-0.31.1/test/spec.txt "$dest/spec.txt"
cd lua-5.4.7/src
gcc $ccflags $ldflags $(ls *.c | grep -v luac.c) -lm -o "$dest/lua"
sed -n '/^\* Copyright (C)/,$p' lua.h > "$dest/LUA-LICENSE.txt"
cd "$work"
cp libexpat-R_2_6_4/expat/COPYING "$dest/EXPAT-LICENSE.txt"
cmake -S libexpat-R_2_6_4/expat -B xml "${cfg[@]}" -DEXPAT_SHARED_LIBS=OFF -DEXPAT_BUILD_TESTS=OFF -DEXPAT_BUILD_EXAMPLES=OFF -DEXPAT_BUILD_DOCS=OFF -DEXPAT_BUILD_TOOLS=ON
ninja -C xml -j6 xmlwf
cp xml/xmlwf "$dest/xmlwf" || cp xml/xmlwf/xmlwf "$dest/xmlwf"
cd "$dest"
wc -c *.txt
ldd xmlwf
echo "<root>x</root>" | ./xmlwf -d .
ls -l
./xmlwf -h | head -20
