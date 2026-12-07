# Include the common BoardConfig
include device/samsung/universal7870-common/BoardConfigCommon.mk

# Inherit proprietary vendor blobs
include vendor/samsung/on7xelte/BoardConfigVendor.mk

DEVICE_PATH := device/samsung/on7xelte

# Bluetooth
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/configs/bluetooth

# Bootanimation
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 1920

# Kernel
TARGET_KERNEL_CONFIG := exynos7870-on7xelte_defconfig

# Lights
TARGET_SPECIFIC_HEADER_PATH := $(DEVICE_PATH)/include $(COMMON_PATH)/include

# OTA assertions
TARGET_OTA_ASSERT_DEVICE := on7xelte,on7xeltektt,on7xeltelgt,on7xelteskt

# Partitions
BOARD_USERDATAIMAGE_PARTITION_SIZE := 10737418240

# Fingerprint
DEVICE_MANIFEST_FILE += device/samsung/universal7870-common/manifest_fingerprint.xml
