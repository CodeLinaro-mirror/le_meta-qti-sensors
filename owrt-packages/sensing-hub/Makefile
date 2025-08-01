include $(TOPDIR)/rules.mk

# Name, version and release number
# The name and version of your package are used to define the variable to point to the build directory of your package: $(PKG_BUILD_DIR)
PKG_NAME:=sensing-hub
PKG_VERSION:=1.0
PKG_RELEASE:=1
PKG_LICENSE:=BSD-3-Clause-Clear
PKG_FIXUP:=autoreconf
PKG_INSTALL:=1

include $(INCLUDE_DIR)/package.mk

# Source settings (i.e. where to find the source codes)
# This is a custom variable, used below
SOURCE_DIR:=$(TOPDIR)/src/vendor/qcom/opensource/sensing-hub

# Package definition; instructs on how and where our package will appear in the overall configuration menu ('make menuconfig')
define Package/sensing-hub
  SECTION:=sensing-hub
  CATEGORY:=SENSOR
  TITLE:=SENSING-HUB
  MAINTAINER:=QTI MM Sensor
  DEPENDS:= +glib2 +liblog +libutils +libcutils +protobuf
endef

PKG_BUILD_DEPENDS:= protobuf/host

# Package description; a more verbose description on what our package does
define Package/sensing-hub/description
  This package contails sensors specific config files
endef

# Package preparation instructions; create the build directory and copy the source code.
# The last command is necessary to ensure our preparation instructions remain compatible with the patching system.
define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	cp -r $(SOURCE_DIR)/* $(PKG_BUILD_DIR)
	$(Build/Patch)
endef

define Build/InstallDev
	$(INSTALL_DIR) $(STAGING_DIR)
	mkdir -p $(STAGING_DIR)/data/persist/hlos_rfs/shared/sensors/config
	mkdir -p $(STAGING_DIR)/usr/lib/pkgconfig
	mkdir -p $(STAGING_DIR)/usr/bin
	mkdir -p $(STAGING_DIR)/usr/include
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/apis/proto/.libs/*.so* $(STAGING_DIR)/usr/lib
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/session/1.0/.libs/*.so* $(STAGING_DIR)/usr/lib
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/examples/SessionClient/.libs/* $(STAGING_DIR)/usr/bin
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/sensing-hub.pc $(STAGING_DIR)/usr/lib/pkgconfig
	$(CP) $(PKG_BUILD_DIR)/apis/proto/*.pb.* $(STAGING_DIR)/usr/include
	$(CP) $(PKG_BUILD_DIR)/apis/proto/*.proto $(STAGING_DIR)/usr/include
	$(CP) $(PKG_BUILD_DIR)/session/1.0/inc/*.h $(STAGING_DIR)/usr/include
	$(CP) $(PKG_BUILD_DIR)/common/inc/suid.h $(STAGING_DIR)/usr/include
	mkdir -p $(STAGING_DIR)/etc/sensors/proto
	$(CP) $(PKG_BUILD_DIR)/apis/proto/*.proto $(STAGING_DIR)/etc/sensors/proto
	$(CP) $(PKG_BUILD_DIR)/apis/proto/google/protobuf/*.proto $(STAGING_DIR)/etc/sensors/proto
endef

# Package install instructions; create a directory inside the package to hold our executable, and then copy the executable we built previously into the folder
define Package/sensing-hub/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/examples/SessionClient/.libs/* $(1)/usr/bin/
	$(INSTALL_DIR) $(1)/etc/sensors/proto
	$(CP) $(PKG_BUILD_DIR)/apis/proto/*.proto $(1)/etc/sensors/proto
	$(CP) $(PKG_BUILD_DIR)/apis/proto/google/protobuf/*.proto $(1)/etc/sensors/proto
	$(CP) $(PKG_BUILD_DIR)/apis/proto/.libs/*.so* $(1)/usr/lib/
	$(CP) $(PKG_BUILD_DIR)/session/1.0/.libs/*.so* $(1)/usr/lib/
endef

# This command is always the last, it uses the definitions and variables we give above in order to get the job done
$(eval $(call BuildPackage,sensing-hub))