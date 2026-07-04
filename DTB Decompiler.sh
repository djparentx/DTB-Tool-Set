#!/bin/bash

# ----------------------------------------------------------
# DTB Decompiler
# ----------------------------------------------------------

if [ "$(id -u)" -ne 0 ]; then
    exec sudo -- "$0" "$@"
fi

if ! which dtc &>/dev/null; then
    apt-get install -y device-tree-compiler
fi

for f in /boot/*.dtb; do
    dtc -I dtb -O dts -o "${f%.dtb}.dts" "$f"
done