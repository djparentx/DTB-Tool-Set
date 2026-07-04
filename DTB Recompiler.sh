#!/bin/bash

# ----------------------------------------------------------
# DTB Recompiler
# ----------------------------------------------------------

if [ "$(id -u)" -ne 0 ]; then
    exec sudo -- "$0" "$@"
fi

if ! which dtc &>/dev/null; then
    apt-get install -y device-tree-compiler
fi

for f in /boot/*.dts; do
    dtc -I dts -O dtb -o "${f%.dts}.dtb" "$f"
done

rm -f /boot/*.dts