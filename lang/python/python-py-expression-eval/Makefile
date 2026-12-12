# SPDX-License-Identifier: GPL-2.0-only

include $(TOPDIR)/rules.mk

PKG_NAME:=python-py-expression-eval
PKG_VERSION:=0.3.14
PKG_RELEASE:=1

PYPI_NAME:=py-expression-eval
PYPI_SOURCE_NAME:=py_expression_eval
PKG_HASH:=ea60f9404a18346d5a63854db21c50666dfb4274ae111000165b31c6f8ab93f1

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=PKG-INFO

PKG_BUILD_DEPENDS:=python-setuptools/host

include ../pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../python3-package.mk

define Package/python3-py-expression-eval
  SECTION:=lang
  CATEGORY:=Languages
  SUBMENU:=Python
  TITLE:=Mathematical expression evaluator
  URL:=https://github.com/AxiaCore/py-expression-eval
  DEPENDS:=+python3-light
endef

define Package/python3-py-expression-eval/description
  Parses and evaluates mathematical expressions given as strings, with
  variables and custom functions, without calling eval().
endef

define Py3Package/python3-py-expression-eval/filespec
+|$(PYTHON3_PKG_DIR)
-|$(PYTHON3_PKG_DIR)/py_expression_eval/tests.py
endef

$(eval $(call Py3Package,python3-py-expression-eval))
$(eval $(call BuildPackage,python3-py-expression-eval))
$(eval $(call BuildPackage,python3-py-expression-eval-src))
