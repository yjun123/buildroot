# Use the external amlogic-boot-fip source tree for FIP packaging.
AMLOGIC_BOOT_FIP_OVERRIDE_SRCDIR = /home/yjun/Data/Projects/Git/amlogic-boot-fip
AMLOGIC_BOOT_FIP_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS = \
	--exclude /build \
	--exclude /build-1 \
	--exclude /build-rokid \
	--exclude /mount-ubifs-rootfs.txt \
	--exclude /mtd_read_data.txt \
	--exclude /read-mtd-corrupted.txt
