LOCAL_PATH := $(call my-dir)
include $(CLEAR_VARS)

LOCAL_PACKAGE_NAME := NotificationLedFrameworkOverlay
LOCAL_CERTIFICATE := platform
LOCAL_SDK_VERSION := current
LOCAL_VENDOR_MODULE := true
LOCAL_RESOURCE_DIR := $(LOCAL_PATH)/res

include $(BUILD_RRO_PACKAGE)
