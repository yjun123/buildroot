# Use the external kernel source tree for the Linux kernel package.
LINUX_OVERRIDE_SRCDIR = /mnt/Git/linux/
# Do not copy existing out-of-tree build artifacts or patch collection.
LINUX_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS = --exclude build --exclude patches
