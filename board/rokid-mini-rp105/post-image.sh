#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
#
# Build a separate UBIFS image for the boot files (Image, DTB and
# extlinux.conf) so it can be written to a dedicated UBI volume.

set -eu

BOARD_DIR="$(cd "$(dirname "$0")" && pwd)"
BINARIES_DIR="$1"
BOOT_ROOTFS_DIR="$BINARIES_DIR/boot"

rm -rf "$BOOT_ROOTFS_DIR"
mkdir -p "$BOOT_ROOTFS_DIR/extlinux"

install -m 0644 "$BINARIES_DIR/Image" "$BOOT_ROOTFS_DIR/Image"
install -m 0644 "$BINARIES_DIR/meson-axg-rokid-mini-rp105.dtb" \
	"$BOOT_ROOTFS_DIR/meson-axg-rokid-mini-rp105.dtb"
install -m 0644 "$BOARD_DIR/extlinux.conf" \
	"$BOOT_ROOTFS_DIR/extlinux/extlinux.conf"

# Match the UBI/UBIFS geometry stored in the defconfig (128 KiB PEB,
# 2 KiB minimum I/O size, LZO runtime compression).
"$HOST_DIR/sbin/mkfs.ubifs" \
	-d "$BOOT_ROOTFS_DIR" \
	-e 0x1f000 \
	-m 0x800 \
	-c 2048 \
	-x lzo \
	-U \
	-o "$BINARIES_DIR/boot.ubifs"
