#!/bin/sh
# Turns the <package>.modaliases files of oot/build-oot-module.sh into
# slate-base's driver index (release/drivers/slate-modules.index): one line
# per device pattern,
#
#   <modalias pattern> TAB <metapackage> TAB <module>
#
# the metapackage being linux-modules-<name>-slate, which meta/build-meta.sh
# builds and which follows the newest Slate kernel. slate-hw-drivers reads
# it to install the driver of a device the kernel tree has none for.
#
#   oot/make-index.sh <folder with *.modaliases> > slate-modules.index
set -eu
dir=${1:?"usage: make-index.sh <folder with *.modaliases>"}
echo "# SlateOS: devices whose driver is a Slate-built out-of-tree module."
echo "# Made by kernel/oot/make-index.sh; do not edit by hand."
found=
for f in "$dir"/linux-modules-*-slate.modaliases; do
    [ -e "$f" ] || continue
    pkg=${f##*/}; pkg=${pkg%.modaliases}
    # linux-modules-<name>-<x.y.z>-<abi>-slate -> linux-modules-<name>-slate
    meta=$(printf '%s\n' "$pkg" | sed -E 's/-[0-9]+\.[0-9]+\.[0-9]+-[^-]+-slate$/-slate/')
    [ "$meta" != "$pkg" ] || { echo "make-index.sh: $pkg is not named after a Slate kernel" >&2; exit 1; }
    awk -F '\t' -v m="$meta" 'NF == 2 && $1 != "" { print $1 "\t" m "\t" $2 }' "$f"
    found=yes
done | sort -u
