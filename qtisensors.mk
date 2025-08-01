include $(INCLUDE_DIR)/target.mk
QTISENSORS:=

## Add target specific packages.
ifeq ($(BOARD),sdxecho)
	QTISENSORS+= sensing-hub
endif
