# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pycron
PKG_VERSION:=3.3.0
PKG_RELEASE:=1

PYPI_NAME:=pycron
PKG_HASH:=877017822a65b949713b4746dcd3a3ff5bbd8b26db55e20e472dc191ea539d69

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=python-hatchling/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pycron
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Simple cron-like parser
  URL:=https://github.com/kipe/pycron
  DEPENDS:=+python3-light
endef

define Package/python3-pycron/description
  Simple cron-like parser for Python, which determines if the current
  datetime matches the conditions.
endef

$(eval $(call Py3Package,python3-pycron))
$(eval $(call BuildPackage,python3-pycron))
$(eval $(call BuildPackage,python3-pycron-src))
