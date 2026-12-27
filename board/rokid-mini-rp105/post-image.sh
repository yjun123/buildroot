#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
#
# Prepare the boot filesystem and Amlogic FIP, then let genimage build the
# boot/rootfs UBI images and the complete NAND image following the partition
# layout in the meson-axg-rokid-mini-rp105 device tree.

set -eu

BOARD_DIR="$(cd "$(dirname "$0")" && pwd)"
BINARIES_DIR="$(cd "$1" && pwd)"
BOOT_ROOTFS_DIR="$BINARIES_DIR/boot"
FIP_TOOL_DIR="$BINARIES_DIR/amlogic-boot-fip"
FIP_OUT_DIR="$BINARIES_DIR/fip"
GENIMAGE_TMP="${BUILD_DIR}/genimage.tmp"

rm -rf "$BOOT_ROOTFS_DIR"
mkdir -p "$BOOT_ROOTFS_DIR/extlinux"

install -m 0644 "$BINARIES_DIR/Image" "$BOOT_ROOTFS_DIR/Image"
install -m 0644 "$BINARIES_DIR/meson-axg-rokid-mini-rp105.dtb" \
	"$BOOT_ROOTFS_DIR/meson-axg-rokid-mini-rp105.dtb"
install -m 0644 "$BOARD_DIR/extlinux.conf" \
	"$BOOT_ROOTFS_DIR/extlinux/extlinux.conf"

# Package U-Boot as an Amlogic FIP image for the bootloader partition.
rm -rf "$FIP_OUT_DIR"
mkdir -p "$FIP_OUT_DIR"
(
	cd "$FIP_TOOL_DIR"
	./build-fip.sh rokid-mini-rp015 \
		"$BINARIES_DIR/u-boot.bin" "$FIP_OUT_DIR"
)

# Build boot.ubifs, boot.ubi, rootfs.ubi and the complete NAND image.
rm -rf "$GENIMAGE_TMP"
"$HOST_DIR/bin/genimage" \
	--rootpath "$BOOT_ROOTFS_DIR" \
	--tmppath "$GENIMAGE_TMP" \
	--inputpath "$BINARIES_DIR" \
	--outputpath "$BINARIES_DIR" \
	--config "$BOARD_DIR/genimage.cfg"
