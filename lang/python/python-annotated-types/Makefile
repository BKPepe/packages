# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-annotated-types
PKG_VERSION:=0.8.0
PKG_RELEASE:=1

PYPI_NAME:=annotated-types
PYPI_SOURCE_NAME:=annotated_types
PKG_HASH:=13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=python-hatchling/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-annotated-types
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Reusable constraint types for typing.Annotated
  URL:=https://github.com/annotated-types/annotated-types
  DEPENDS:=+python3-light
endef

define Package/python3-annotated-types/description
  Reusable constraint types such as Gt, Len or Timezone to use with
  typing.Annotated. Libraries like pydantic read them as metadata.
endef

$(eval $(call Py3Package,python3-annotated-types))
$(eval $(call BuildPackage,python3-annotated-types))
$(eval $(call BuildPackage,python3-annotated-types-src))
