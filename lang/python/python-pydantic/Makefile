# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pydantic
PKG_VERSION:=2.14.4
PKG_RELEASE:=1

PYPI_NAME:=pydantic
PKG_HASH:=7c19f1d46f8accf55a4617a6116e1ade64840870f397b846a2c53fb9019414ba

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE
PKG_CPE_ID:=cpe:/a:pydantic:pydantic

PKG_BUILD_DEPENDS:=python-hatchling/host python-hatch-fancy-pypi-readme/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-pydantic
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Data validation using Python type hints
  URL:=https://github.com/pydantic/pydantic
  DEPENDS:= \
	+python3-light \
	+python3-decimal \
	+python3-urllib \
	+python3-uuid \
	+python3-annotated-types \
	+python3-pydantic-core \
	+python3-typing-extensions \
	+python3-typing-inspection
endef

define Package/python3-pydantic/description
  Data validation and settings management using Python type hints. You
  describe the data as classes with annotated fields, and pydantic
  validates and converts the input.
endef

$(eval $(call Py3Package,python3-pydantic))
$(eval $(call BuildPackage,python3-pydantic))
$(eval $(call BuildPackage,python3-pydantic-src))
