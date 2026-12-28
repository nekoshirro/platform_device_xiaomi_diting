#
# Copyright (C) 2024-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from diting device
$(call inherit-product, device/xiaomi/diting/device.mk)

# Inherit from common Shinkai configuration
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

TARGET_SCREEN_WIDTH := 1220

PRODUCT_NAME := shinkai_diting
PRODUCT_DEVICE := diting
PRODUCT_MANUFACTURER := Xiaomi

# Set BUILD_FINGERPRINT variable to be picked up by both system and vendor build.prop
BUILD_FINGERPRINT := Xiaomi/diting/diting:15/AQ3A.250226.002/OS3.0.4.0.VLFCNXM:user/release-keys

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
SHINKAI_MAINTAINER := Hafidz_Muzakky
