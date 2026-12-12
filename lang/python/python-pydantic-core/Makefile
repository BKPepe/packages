# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-pydantic-core
PKG_VERSION:=2.50.5
PKG_RELEASE:=1

PYPI_NAME:=pydantic-core
PYPI_SOURCE_NAME:=pydantic_core
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION)-vendor.tar.zst
PKG_SOURCE_URL:=@OPENWRT
PKG_SOURCE_PROTO:=cargo-vendor-archive
PKG_VENDOR_FILE:=$(PYPI_SOURCE_NAME)-$(PKG_VERSION).tar.gz
PKG_VENDOR_URL:=https://files.pythonhosted.org/packages/source/p/$(PYPI_NAME)
PKG_VENDOR_HASH:=1e740886083ff95530d694e6a3f09ed914bcf92a496d16acd307c6c3484fc36d
PKG_HASH:=ad794929c00f08af9466fe707bba84cac8f05dcb4f5eb5e884f742df5b994ce9

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=python-maturin/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk
include $(INCLUDE_DIR)/rust-values.mk

PKG_BUILD_DEPENDS+=$(RUST_PKG_BUILD_DEPENDS)
PKG_CONFIG_DEPENDS+=$(RUST_PKG_CONFIG_DEPENDS)

define Package/python3-pydantic-core
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Core validation logic of pydantic
  URL:=https://github.com/pydantic/pydantic
  DEPENDS:= \
	+python3-light \
	+python3-decimal \
	+python3-uuid \
	+python3-typing-extensions \
	$(RUST_PKG_DEPENDS)
endef

define Package/python3-pydantic-core/description
  The validation and serialization core of pydantic, written in Rust.
  It is not meant to be used on its own, install python3-pydantic.
endef

$(eval $(call Py3Package,python3-pydantic-core))
$(eval $(call BuildPackage,python3-pydantic-core))
$(eval $(call BuildPackage,python3-pydantic-core-src))
