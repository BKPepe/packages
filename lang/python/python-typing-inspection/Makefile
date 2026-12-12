# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-typing-inspection
PKG_VERSION:=0.4.5
PKG_RELEASE:=1

PYPI_NAME:=typing-inspection
PYPI_SOURCE_NAME:=typing_inspection
PKG_HASH:=7f16c411e7930dc79596d42ab44672a3fe5f60eb34b781a1647e7872363120c7

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=python-hatchling/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-typing-inspection
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Runtime typing introspection tools
  URL:=https://github.com/pydantic/typing-inspection
  DEPENDS:=+python3-light +python3-typing-extensions
endef

define Package/python3-typing-inspection/description
  Tools to inspect type annotations at runtime. pydantic uses them to
  read typing qualifiers and special forms.
endef

$(eval $(call Py3Package,python3-typing-inspection))
$(eval $(call BuildPackage,python3-typing-inspection))
$(eval $(call BuildPackage,python3-typing-inspection-src))
