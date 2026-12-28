ifeq ($(TARGET_DEVICE),diting)
LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := RemovePackagesDiting
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_TAGS := optional
LOCAL_OVERRIDES_PACKAGES := \
    Aperture \
    DeskClock \
    Etar \
    Eleven \
    FMRadio \
    Gallery2 \
    Glimpse \
    Jelly \
    Recorder \
    Twelve
LOCAL_UNINSTALLABLE_MODULE := true
LOCAL_CERTIFICATE := PRESIGNED
LOCAL_SRC_FILES := /dev/null
include $(BUILD_PREBUILT)
endif
