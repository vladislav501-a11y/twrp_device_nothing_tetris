#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 The TWRP Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/nothing/tetris

# Enable Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Dynamic Partitions
PRODUCT_BUILD_SUPER_PARTITION := false
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Partitions & Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.1-impl-mock

# A/B & Update Engine (for Install / payload.bin flashing)
PRODUCT_PACKAGES += \
    update_engine_sideload \
    otapreopt_script \
    cppreopts.sh \
    update_verifier \
    checkpoint_gc

# Boot Control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot-service.default_recovery \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-service
