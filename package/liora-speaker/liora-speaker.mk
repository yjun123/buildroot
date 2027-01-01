################################################################################
#
# liora-speaker
#
################################################################################

LIORA_SPEAKER_VERSION = V0.2.0
LIORA_SPEAKER_SITE = $(call github,yjun123,liora-speaker,$(LIORA_SPEAKER_VERSION))
LIORA_SPEAKER_LICENSE = MIT
LIORA_SPEAKER_LICENSE_FILES = LICENSE
LIORA_SPEAKER_DEPENDENCIES = alsa-lib libglib2 sbc host-pkgconf

LIORA_SPEAKER_GIO_CFLAGS = `$(PKG_CONFIG_HOST_BINARY) --cflags gio-2.0`
LIORA_SPEAKER_GIO_LIBS = `$(PKG_CONFIG_HOST_BINARY) --libs gio-2.0`

define LIORA_SPEAKER_BUILD_CMDS
	mkdir -p $(@D)/build/obj
	for src in $(@D)/daemon/*.c; do \
		$(TARGET_CC) $(TARGET_CFLAGS) -pthread \
			$(LIORA_SPEAKER_GIO_CFLAGS) -I$(@D)/daemon \
			-c "$$src" \
			-o "$(@D)/build/obj/$$(basename "$$src" .c).o" || exit 1; \
	done
	$(TARGET_CC) $(TARGET_LDFLAGS) -pthread \
		-o $(@D)/build/liora-bridge \
		$(@D)/build/obj/*.o \
		$(LIORA_SPEAKER_GIO_LIBS) -lasound -lsbc -lm
endef

define LIORA_SPEAKER_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/build/liora-bridge \
		$(TARGET_DIR)/usr/bin/liora-bridge
	$(INSTALL) -D -m 0755 $(@D)/scripts/uac2-gadget.sh \
		$(TARGET_DIR)/usr/bin/uac2-gadget.sh
	$(INSTALL) -D -m 0755 $(@D)/scripts/audio-bridge.sh \
		$(TARGET_DIR)/usr/bin/audio-bridge.sh
endef

$(eval $(generic-package))
