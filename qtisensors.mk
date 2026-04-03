include $(INCLUDE_DIR)/target.mk
QTISENSORS:=

## Add target specific packages.
ifeq ($(BOARD),echo)
	QTISENSORS+= sensing-hub
endif
