################################################################################
#
# fastfetch
#
################################################################################

FASTFETCH_VERSION = 2.72.0
FASTFETCH_SITE = $(call github,fastfetch-cli,fastfetch,$(FASTFETCH_VERSION))
FASTFETCH_LICENSE = MIT
FASTFETCH_LICENSE_FILES = LICENSE
FASTFETCH_DEPENDENCIES = host-pkgconf

FASTFETCH_CONF_OPTS = -DINSTALL_LICENSE=OFF

$(eval $(cmake-package))
