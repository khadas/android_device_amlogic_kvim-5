#
# Copyright (C) 2013 The Android Open-Source Project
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

# Enforce generic ramdisk allow list
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)

ifeq ($(LAUNCH_VERSION),B)
PRODUCT_SHIPPING_API_LEVEL := 36
else ifeq ($(LAUNCH_VERSION),V)
PRODUCT_SHIPPING_API_LEVEL := 35
else ifeq ($(LAUNCH_VERSION),U)
PRODUCT_SHIPPING_API_LEVEL := 34
else ifeq ($(LAUNCH_VERSION),T)
PRODUCT_SHIPPING_API_LEVEL := 33
else ifeq ($(LAUNCH_VERSION),S)
PRODUCT_SHIPPING_API_LEVEL := 31
else ifeq ($(LAUNCH_VERSION),R)
PRODUCT_SHIPPING_API_LEVEL := 30
else
PRODUCT_SHIPPING_API_LEVEL := 29
endif

#DEVICE_MANIFEST_FILE
DEVICE_MANIFEST_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/manifest_common.xml


# ifeq ($(BOARD_ADLA_SERVICE_ENABLE), true)
# DEVICE_MANIFEST_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/manifest_adla.xml
# endif
#DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE
ifneq ($(PRODUCT_SHIPPING_API_LEVEL), 29)
ifeq ($(TARGET_BUILD_LIVETV),true)
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/device_matrix_product_amlogic_tv.xml
endif
ifeq ($(PRODUCT_SUPPORT_DTVKIT),true)
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/device_matrix_product_amlogic_dtvkit.xml
endif
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/device_matrix_product_amlogic.xml
endif

ifeq ($(PRODUCT_SUPPORT_ASPLAYER),true)
DEVICE_PRODUCT_COMPATIBILITY_MATRIX_FILE += device/amlogic/common/hidl_manifests/$(PRODUCT_SHIPPING_API_LEVEL)/device_matrix_product_amlogic_asplayer.xml
endif

# Set Vendor SPL to match platform
VENDOR_SECURITY_PATCH = $(PLATFORM_SECURITY_PATCH)

# Set boot SPL
BOOT_SECURITY_PATCH = $(PLATFORM_SECURITY_PATCH)

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.boot_security_patch=$(BOOT_SECURITY_PATCH)


PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_SOONG_NAMESPACES += \
    device/amlogic/common \
    hardware/amlogic \
    vendor/amlogic/common \
    vendor/amlogic/reference \
    vendor/amlogic/$(PRODUCT_DIR) \
    device/amlogic/kvim-5

ifneq ($(TARGET_BUILD_TABLET), true)
PRODUCT_CHARACTERISTICS := tv,nosdcard
else
PRODUCT_CHARACTERISTICS := tablet,nosdcard
endif

#TARGET_KERNEL_USE ?= 6.12
# Page agnostic support - will build ELF files 16K aligned,
# which will allow 4k/16k page size aligned kernels
PRODUCT_MAX_PAGE_SIZE_SUPPORTED := 16384
PRODUCT_NO_BIONIC_PAGE_SIZE_MACRO := true
#PRODUCT_16K_DEVELOPER_OPTION := true
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false


PRODUCT_TAGS += dalvik.gc.type-precise

PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/init.amlogic.board.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.amlogic.board.rc

#########################################################################
#
# Media codec
#
#########################################################################
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/media_codecs_performance.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/media_codecs_google_performance_video.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_performance_video.xml

# for ccodec encoder xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/encoder/media_codecs_amlogic_encoder.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_encoder.xml

# for encoder performance xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/encoder/media_codecs_amlogic_performance_encoder.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_encoder.xml

# for h264 xml
ifeq ($(TARGET_VENDOR_H264_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_avc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_avc.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_avc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_avc.xml
endif

# for h265 xml
ifeq ($(TARGET_VENDOR_H265_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_hevc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_hevc.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_hevc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_hevc.xml
endif

# for vp9 xml
ifeq ($(TARGET_VENDOR_VP9_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_vp9.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_vp9.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_vp9.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_vp9.xml
endif

# for av1 xml
ifeq ($(TARGET_VENDOR_AV1_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_av1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_av1.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_av1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_av1.xml
endif

# for mpeg2 xml
ifeq ($(TARGET_VENDOR_MPEG2_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_mpeg2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_mpeg2.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_mpeg2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_mpeg2.xml
endif

# for mpeg4 xml
ifeq ($(TARGET_VENDOR_MPEG4_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_mpeg4.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_mpeg4.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_mpeg4.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_mpeg4.xml
endif

# for mjpeg xml
ifeq ($(TARGET_VENDOR_MJPEG_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_mjpeg.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_mjpeg.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_mjpeg.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_mjpeg.xml
endif

# for soft jpeg xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_jpeg_sw.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_jpeg_sw.xml

# for oem partition without license files
ifneq ($(TARGET_BUILD_OEM_WITH_LICENSE_FILES), true)
ifeq ($(TARGET_BUILD_WITH_DOVI),true)
ifeq ($(TARGET_VENDOR_H264_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_avc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amdolby_vision_avc.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_avc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance_amdolby_vision_avc.xml
endif
ifeq ($(TARGET_VENDOR_H265_C2_SUPPORT), true)
    PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_hevc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amdolby_vision_hevc.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_hevc.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance_amdolby_vision_hevc.xml
endif
ifeq ($(TARGET_VENDOR_AV1_C2_SUPPORT), true)
    PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_av1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amdolby_vision_av1.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_av1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_performance_amdolby_vision_av1.xml
endif
endif
endif ### end for TARGET_BUILD_OEM_WITH_LICENSE_FILES

ifeq ($(TARGET_WITH_MEDIA_EXT), true)
#for vc1 xml
ifeq ($(TARGET_VENDOR_VC1_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_vc1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_vc1.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_vc1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_vc1.xml
endif

#for WMV3 xml
ifeq ($(TARGET_VENDOR_WMV3_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_wmv3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_wmv3.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_wmv3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_wmv3.xml
endif

#for avs xml
ifeq ($(TARGET_VENDOR_AVS_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_avs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_avs.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_avs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_avs.xml
endif
#for avs2 xml
ifeq ($(TARGET_VENDOR_AVS2_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_avs2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_avs2.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_avs2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_avs2.xml
endif
#for avs3 xml
ifeq ($(TARGET_VENDOR_AVS3_C2_SUPPORT), true)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_avs3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_avs3.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_avs3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_avs3.xml
endif

#for ext soft dec xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_video_ext.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_video_ext.xml
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/c2/media_codecs_amlogic_performance_video_ext.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_amlogic_performance_video_ext.xml
endif

#Display config
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/mesondisplay.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/mesondisplay.cfg \
    device/amlogic/$(PRODUCT_DIR)/files/mesondisplay.cfg:recovery/root/sbin/mesondisplay.cfg \
    device/amlogic/common/config/framerate.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/framerate.cfg

# ddr 1g config file
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/mem_mode/mem_1g_ro.prop:$(TARGET_COPY_OUT_VENDOR)/etc/mem_1g_ro.prop

# Include drawables for all densities
PRODUCT_AAPT_CONFIG := normal large xlarge hdpi xhdpi
ifeq ($(CONFIG_DEVICE_LOW_RAM), true)
PRODUCT_AAPT_PREF_CONFIG := mdpi
else
PRODUCT_AAPT_PREF_CONFIG := xhdpi
endif

#########################################################################
#
# Audio
#
#########################################################################
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/audio_effects.conf:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.conf

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
# for 120zh display mode support
PRODUCT_PACKAGES += DLGOverlay

PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/mixer_paths_hdmitx_only.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml
else
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml
endif

# Power hint config
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json

#########################################################################
#
# NN
#
#########################################################################
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/face_detect512.nb:$(TARGET_COPY_OUT_VENDOR)/etc/face_detect512.nb

ifneq ($(TARGET_BUILD_TABLET), true)
PRODUCT_CHARACTERISTICS := kvim-5,nosdcard
ifeq ($(BOARD_COMPILE_ATV), false)
PRODUCT_PACKAGES += BDSFrameworkOverlay
endif
else
PRODUCT_CHARACTERISTICS := tablet,nosdcard
PRODUCT_PACKAGE_OVERLAYS := \
    device/amlogic/common/products/tablet/overlay
endif


# add ms12 v2 dap tuning file(dat/xml)
PRODUCT_COPY_FILES += \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_2.0.0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning.xml \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_2.0.0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28.xml \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_4.0.0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28_4.0.0.xml \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_2.1.0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28_2.1.0.xml

PRODUCT_COPY_FILES += \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_2.0.0_0_internal_speaker_48000_6.dat:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning.dat \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_2.0.0_internal_speaker_48000_12.dat:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28.dat \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_4.0.0_0_internal_speaker_48000_12.dat:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28_4.0.0.dat \
     device/amlogic/$(PRODUCT_DIR)/files/speaker_v28_2.1.0_0_internal_speaker_48000_12.dat:$(TARGET_COPY_OUT_VENDOR)/etc/ms12_tuning_v28_2.1.0.dat

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.picture_in_picture.xml:vendor/etc/permissions/android.software.picture_in_picture.xml

ifneq ($(TARGET_BUILD_TABLET), true)
# setup dalvik vm configs.
$(call inherit-product, frameworks/native/build/tablet-7in-hdpi-1024-dalvik-heap.mk)

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
$(call inherit-product, device/amlogic/common/products/mbox/kvim-5/device.mk)
else
$(call inherit-product, device/amlogic/common/products/tv/kvim-5/device.mk)
endif
else
# setup dalvik vm configs.
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)
$(call inherit-product, device/amlogic/common/products/tablet/kvim-5/device.mk)
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/touchscreen.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/touchscreen.rc
endif

#Dolby MS12 2.4 Decryption
include device/amlogic/common/dolby_ms12/dolby_ms12.mk

#########################################################################
#
#  GPU
#
#########################################################################
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/mali_platform.config:$(TARGET_COPY_OUT_VENDOR)/etc/mali_platform.config

ifeq ($(BOARD_USES_DYNAMIC_FINGERPRINT),true)
PRODUCT_OEM_PROPERTIES := ro.product.name
PRODUCT_OEM_PROPERTIES += ro.product.brand
PRODUCT_OEM_PROPERTIES += ro.product.device
PRODUCT_OEM_PROPERTIES += ro.product.manufacturer
PRODUCT_OEM_PROPERTIES += ro.product.model
endif


ifeq ($(TARGET_BUILD_GMS), true)
# GMS build
#PRODUCT_ENFORCE_ARTIFACT_PATH_REQUIREMENTS := relaxed
#include vendor/partner_gms/products/gms_product_enforcement_allow_list.mk
$(call inherit-product, vendor/partner_gms/products/gms_64bit_only.mk)
endif

PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/public.libraries-amlogic.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-amlogic.txt

#########################################################################
#
#  Bluetooth
#
#########################################################################
BOARD_ENABLE_LE_AUDIO:=false
