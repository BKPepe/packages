# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#

include $(TOPDIR)/rules.mk

PKG_NAME:=bigclown-mqtt2influxdb
PKG_VERSION:=2.0.6
PKG_RELEASE:=1

PYPI_NAME:=mqtt2influxdb
PKG_HASH:=4eb0fdca8441cfa1f42312054f095a189ecba82435b82d7da4eb207811efe83b

PKG_MAINTAINER:=Josef Schlehofer <pepe.schlehofer@gmail.com>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=LICENSE

PKG_BUILD_DEPENDS:=python-hatchling/host

include ../../../lang/python/pypi.mk
include $(INCLUDE_DIR)/package.mk
include ../../../lang/python/python3-package.mk

define Package/bigclown-mqtt2influxdb
  SECTION:=utils
  CATEGORY:=Utilities
  SUBMENU:=BigClown
  TITLE:=MQTT to InfluxDB bridge
  URL:=https://github.com/hardwario/mqtt2influxdb
  DEPENDS:= \
    +python3-light \
    +python3-logging \
    +python3-click \
    +python3-jsonpath-ng \
    +python3-paho-mqtt \
    +python3-py-expression-eval \
    +python3-pycron \
    +python3-pydantic \
    +python3-requests \
    +python3-yaml
endef

define Package/bigclown-mqtt2influxdb/description
  Subscribes to MQTT topics and writes the values as points to InfluxDB.
  Fields and tags are picked from the topic and the payload with JSONPath.
  Writes go to the /api/v2/write endpoint of InfluxDB 3, 2.x or 1.8.
endef

define Py3Package/bigclown-mqtt2influxdb/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin/

	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/init $(1)/etc/init.d/bigclown-mqtt2influxdb
	$(INSTALL_DATA) ./files/config.yml $(1)/etc/bigclown-mqtt2influxdb.yml
endef

define Package/bigclown-mqtt2influxdb/conffiles
/etc/bigclown-mqtt2influxdb.yml
endef

$(eval $(call Py3Package,bigclown-mqtt2influxdb))
$(eval $(call BuildPackage,bigclown-mqtt2influxdb))
