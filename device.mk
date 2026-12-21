#
# Copyright (C) 2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/samsung/on7xelte

# Device Overlay (use PRODUCT_PACKAGE_OVERLAYS to take priority over universal7870-common)
PRODUCT_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay

# Screen density (1080x1920, 420 dpi)
PRODUCT_AAPT_PREF_CONFIG := xxhdpi
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=420

# Audio
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_0.xml

# Fingerprint
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.samsung \
    libbauthserver

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.fingerprint.type=home

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.fingerprint.xml

# Notification LED
ifeq ($(PLATFORM_SDK_VERSION),29)
# LineageOS 17.1 (Android 10) does not support static RROs targeting
# lineageos.platform or requiredSystemPropertyName in idmap2 scan.
# Use a static product overlay on Android 10 so it overrides universal7870-common.
PRODUCT_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay-los17
else
# Conditional RROs for variants with RGB LED (LineageOS 18.1+)
PRODUCT_PACKAGES += \
    NotificationLedFrameworkOverlay \
    NotificationLedLineageOverlay
endif
