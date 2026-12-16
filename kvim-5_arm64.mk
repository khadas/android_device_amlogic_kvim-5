# Copyright (C) 2018 Amlogic Inc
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
# This file is the build configuration for a full Android
# build for Meson reference board.
#
#ATV version, need compile DRM related modules
BOARD_COMPILE_HDMITX_ONLY := false
BOARD_COMPILE_ATV := false
BOARD_COMPILE_CTS := false
ifneq ($(BOARD_COMPILE_ATV),false)
  BOARD_COMPILE_CTS := true
endif

PRODUCT_DIR := kvim-5
# For android 64 bit system
ANDROID_BUILD_TYPE = 64

TARGET_BUILD_KERNEL_VERSION ?= 6.12

TARGET_BUILD_TABLET := true

 # kvim-5 use new selinux
TARGET_SELINUX_LEGACY := false

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
# build as mbox
BOARD_HWC_DISPLAY_TOPOLOGY ?= hdmi_only
TARGET_BUILD_TABLET := false
IS_MULTIDISPLAY := false
PRODUCT_SUPPORT_CEC_EARC := false
PRODUCT_SUPPORT_4K_UI := false
PRODUCT_SUPPORT_HDMI_INPUT_SWITCH := false
else
BOARD_HWC_DISPLAY_TOPOLOGY ?= panel_primary_hdmi_extend
IS_MULTIDISPLAY := true
PRODUCT_SUPPORT_4K_UI := false
endif
PRODUCT_PROPERTY_OVERRIDES += ro.rk.ethernet_settings=true
########################################################################
# put ms12 ddp dtshd dovi related to oem partitions.
########################################################################
TARGET_BUILD_OEM_WITH_LICENSE_FILES := true

########################################################################
# Use ATK UI for A311Y3
########################################################################
ifeq ($(TARGET_BUILD_TABLET),true)
PRODUCT_SUPPORT_ATK_UI := false
else
PRODUCT_SUPPORT_ATK_UI := true
endif

########################################################################
# Dynamic enable start/stop zygote_secondary in 64bits
# and 32bit system, default closed
#TARGET_DYNAMIC_ZYGOTE_SECONDARY_ENABLE := true

# Inherit from those products. Most specific first.
########################################################################
ifeq ($(ANDROID_BUILD_TYPE), 64)
$(call inherit-product, build/target/product/core_64_bit.mk)
# Enable DM file pre-opting to reduce first boot time
PRODUCT_DEX_PREOPT_GENERATE_DM_FILES := true
PRODUCT_DEX_PREOPT_DEFAULT_COMPILER_FILTER := verify
endif
ifeq ($(TARGET_BUILD_TABLET),true)
# TODO move to common tablet
# tablet permissions
PRODUCT_COPY_FILES += \
    device/amlogic/common/products/tablet/permissions/tablet_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_core_hardware.xml \
    device/amlogic/common/products/tablet/permissions/tablet_sdk_excluded_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_sdk_excluded_core_hardware.xml

$(call inherit-product-if-exists, vendor/google/google.mk)

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/app/GoogleExtShared/GoogleExtShared.apk \
    system/app/GoogleExtShared/oat/% \
    system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk \
    system/priv-app/GooglePackageInstaller/oat/% \
    system/app/GooglePrintRecommendationService/GooglePrintRecommendationService.apk \
    system/app/GooglePrintRecommendationService/oat/% \
    system/priv-app/TagGoogle/TagGoogle.apk \
    system/priv-app/TagGoogle/oat/% \
    system/etc/permissions/privapp-permissions-google-system.xml \
    system/etc/sysconfig/google-hiddenapi-package-allowlist.xml \

else
# For overlaying the google ATV default tv_core_hardware.xml, don't move
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/permissions/tv_core_hardware.xml:system/etc/permissions/tv_core_hardware.xml

$(call inherit-product, device/google/atv/products/atv_mainline_system.mk)

# GTVS
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/app/GoogleExtShared/GoogleExtShared.apk \
    system/etc/permissions/privapp-permissions-google.xml \
    system/etc/permissions/privapp-permissions-atv.xml \
    system/priv-app/GooglePackageInstaller/GooglePackageInstaller.apk \
    system/usr/idc/virtual-remote.idc \
    system/usr/keylayout/virtual-remote.kl \
    system/usr/keychars/virtual-remote.kcm

endif # end for TARGET_BUILD_TABLET

# Mainline modules
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/apex/com.android.apex.cts.shim.apex \
    system/apex/com.android.extservices.gms.apex \
    system/apex/com.android.extservices.gms/% \
    system/apex/com.android.permission.gms.apex \
    system/apex/com.android.permission.gms/% \
    system/apex/com.android.tethering.inprocess/% \
    system/app/PlatformCaptivePortalLogin/PlatformCaptivePortalLogin.apk \
    system/etc/permissions/GoogleExtServices_permissions.xml \
    system/etc/permissions/GooglePermissionController_permissions.xml \
    system/priv-app/InProcessNetworkStack/InProcessNetworkStack.apk \
    system/priv-app/PlatformNetworkPermissionConfig/PlatformNetworkPermissionConfig.apk

# dexopt files are side-effects of already allowed files
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += %.odex %.vdex %.art


#add meson display
PRODUCT_PACKAGES += \
    libmeson_display_adapter_remote \
    libwhiteboard_adapter.amlogic \
    libdrm

#ANGLE
PRODUCT_PACKAGES += \
    ANGLE \
    ANGLE_settings

#add for virtual display
PRODUCT_PROPERTY_OVERRIDES += \
        debug.sf.display_white_lists=ScreenRecorder:scrcpy:Overlay:ScreenCapture-0:Recording \
		debug.sf.display_package_white_lists=wifi \
        debug.sf.productionize_readback_screenshot=true

NEED_ISP := true

PRODUCT_COPY_FILES += \
      device/amlogic/$(PRODUCT_DIR)/files/privapp_allowlist_android.ext.services.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp_allowlist_android.ext.services.xml

ifeq ($(PRODUCT_SUPPORT_4K_UI), true)
#config of 2160UI surfaceflinger
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=480 \
    ro.surface_flinger.max_external_display_graphics_width=1920 \
    ro.surface_flinger.max_external_display_graphics_height=1080
PRODUCT_PACKAGES += 4KUIOverlay
else
#config of 1080UI surfaceflinger
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=240
endif

PRODUCT_COPY_FILES += \
      device/amlogic/$(PRODUCT_DIR)/files/default_display_config.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/default.xml
# config of surfaceflinger
PRODUCT_PRODUCT_PROPERTIES += \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=3

#########################################################################
#
#                          CCodec
#
##########################################################################
VENDOR_MEDIA_CODEC2_SUPPORT := true
VENDOR_MEDIA_CODEC2_USE_AIDL := true
VENDOR_ENCODER_SUPPORT_TAHOE := true

ifeq ($(VENDOR_ENCODER_SUPPORT_TAHOE),true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib/lib_encoder_media_process.so \
	      vendor/amlogic/common/libencoder/lib/ 2>/dev/null || true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib64/lib_encoder_media_process.so \
	      vendor/amlogic/common/libencoder/lib64/ 2>/dev/null || true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib/lib_amvenc.so \
	      vendor/amlogic/common/libencoder/lib/ 2>/dev/null || true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib64/lib_amvenc.so \
	      vendor/amlogic/common/libencoder/lib64/ 2>/dev/null || true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib/libmediaprocess_sw_hevc.so \
	      vendor/amlogic/common/libencoder/lib/ 2>/dev/null || true)
$(shell cp -f vendor/amlogic/common/libencoder/a9/lib64/libmediaprocess_sw_hevc.so \
	      vendor/amlogic/common/libencoder/lib64/ 2>/dev/null || true)
endif


#########################################################################
#
#                          DV
#
##########################################################################
#VENDOR_MEDIA_DV_SUPPORT := true

#########################################################################
#
#                supported AML video decoder format
#
##########################################################################
include device/amlogic/$(PRODUCT_DIR)/aml_media_support.mk

#########################################################################
#
#                         media modules
#
##########################################################################
TARGET_WITH_A9_MEDIA_MODULES := true

#kernel version kernel
TARGET_BUILD_KERNEL_USING_14_5.15 ?= true

########################################################################
#
#                            TV
#
########################################################################
PRODUCT_SUPPORT_DTVKIT ?= false
TARGET_BUILD_IRDETO ?= false
SUPPORT_CBS ?= false
TARGET_BUILD_LIVETV := true
ifeq ($(TARGET_PRODUCT),ac212)
PRODUCT_SUPPORT_DTVKIT := false
endif
ifeq ($(TARGET_BUILD_IRDETO),true)
TARGET_BUILD_LIVETV := true
endif

ifeq ($(SUPPORT_CBS),true)
SUPPORT_TUNERHAL := true
CBS_VERSION := V3
TARGET_BUILD_LIVETV :=true
endif

ifeq ($(PRODUCT_SUPPORT_DTVKIT),true)
SUPPORT_DTVKIT_IN_VENDOR := true
TARGET_BUILD_LIVETV := true
endif

ifeq ($(PRODUCT_SUPPORT_DTVKIT),true)

#PRODUCT_SUPPORT_DTVKIT_PIP := true
#PRODUCT_SUPPORT_DTVKIT_FCC := true

ifeq ($(PRODUCT_SUPPORT_DTVKIT_PIP),true)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.tv.dtv.pipfcc.architecture=true \
    vendor.amtsplayer.pipeline=1 \
    vendor.tv.dtv.enable.pip=true
endif

ifeq ($(PRODUCT_SUPPORT_DTVKIT_FCC),true)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.tv.dtv.pipfcc.architecture=true \
    vendor.amtsplayer.pipeline=1 \
    vendor.tv.dtv.enable.fcc=true
endif
endif#dtvkit

ifeq ($(TARGET_BUILD_LIVETV),true)
PRODUCT_PACKAGES += \
    droidlogic.tv.software.core.xml

#dvbstack
PRODUCT_ADTV_CONFIG := disable_adtv
BOARD_HAS_ADTV := false
BOARD_DISABLE_DVB_AUDIO := true

#dtvkit
ifneq ($(TARGET_BUILD_IRDETO),true)
#PRODUCT_SUPPORT_DTVKIT := true
#SUPPORT_DTVKIT_IN_VENDOR := true
endif
endif

#do not enable it in aosp build
ifneq ($(BOARD_COMPILE_ATV),false)
BOARD_ENABLE_FAR_FIELD_AEC := true
endif
ifeq ($(TARGET_BUILD_TABLET),true)
$(call inherit-product, device/amlogic/common/products/tablet/product_tablet.mk)
else
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
$(call inherit-product, device/amlogic/common/products/mbox/product_mbox.mk)
else
$(call inherit-product, device/amlogic/common/products/tv/product_tv.mk)
endif
endif
$(call inherit-product, device/amlogic/$(PRODUCT_DIR)/device.mk)
$(call inherit-product, device/amlogic/$(PRODUCT_DIR)/vendor_prop.mk)
$(call inherit-product-if-exists, vendor/amlogic/$(PRODUCT_DIR)/device-vendor.mk)
#add feature mediashell.vp9_mirror
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/permissions/com.google.android.apps.mediashell.vp9_mirror.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.apps.mediashell.vp9_mirror.xml

########################################################################
#
#                            ADLA
#
########################################################################
# kvim-5 has NN
BOARD_ADLA_SERVICE_ENABLE := true
$(call inherit-product, vendor/amlogic/common/adla_lib/adla.mk)


#########################################################################
#
#                                                CTC
#
#########################################################################
BUILD_WITH_CTC_MEDIAPROCESSOR := true

#########################################################################
#
#  Amlogic Media Platform API
#
#########################################################################
BUILD_WITH_AML_MP := true

#########################################################################
#
#  Media extension
#
#########################################################################
TARGET_WITH_MEDIA_EXT_LEVEL := 4

PRODUCT_NAME := kvim-5_arm64
PRODUCT_DEVICE := kvim-5
PRODUCT_BRAND := Amlogic
PRODUCT_MODEL := kvim-5
PRODUCT_MANUFACTURER := Amlogic

PRODUCT_PROPERTY_OVERRIDES += \
    ro.soc.manufacturer=Amlogic \
    ro.soc.model=A311Y3

ifeq ($(TARGET_BUILD_TABLET),true)
PRODUCT_TYPE := tablet
else
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
PRODUCT_TYPE := mbox
else
PRODUCT_TYPE := tv
endif
endif

WITH_LIBPLAYER_MODULE := false

BOARD_AML_VENDOR_PATH := vendor/amlogic/common/
BOARD_WIDEVINE_TA_PATH := vendor/amlogic/

OTA_UP_PART_NUM_CHANGED := false

PLATFORM_TDK_VERSION := 44
BOARD_AML_SOC_TYPE ?= A311Y3
BOARD_AML_TDK_KEY_PATH := device/amlogic/common/tdk_keys/
BUILD_WITH_AVB := true
BOARD_USES_VBMETA_SYSTEM := true

BOARD_USES_ODM_EXTIMAGE := true

#LAUNCH_VERSION default B
LAUNCH_VERSION ?= B

BOARD_DM_TIMEOUT ?= true

TARGET_USE_AML_EROFS_TOOL := true

ifneq ($(filter T U V B,$(LAUNCH_VERSION)),)
TARGET_GPT_PART ?= true
BUILDING_INIT_BOOT_IMAGE ?= true

# use hwc 3 AIDL service
HWC_ENABLE_AIDL := true
endif

ifneq ($(filter V B,$(LAUNCH_VERSION)),)
AML_GPT_PART := device/amlogic/kvim-5/part_table_6_12.txt
endif

ifeq ($(LAUNCH_VERSION),U)
AML_GPT_PART := device/amlogic/kvim-5/part_table_5_15.txt
endif

ifeq ($(LAUNCH_VERSION),T)
AML_GPT_PART := device/amlogic/kvim-5/part_table_33.txt
endif

ifeq ($(LAUNCH_VERSION),S)
TARGET_GPT_PART ?= true
AML_GPT_PART := device/amlogic/kvim-5/part_table_31.txt
endif

ifneq ($(filter T U V B,$(LAUNCH_VERSION)),)
ifneq ($(KERNEL_A32_SUPPORT),true)
ifeq ($(TARGET_BUILD_KERNEL_VERSION),6.12)
BOARD_PREBUILT_BOOTIMAGE := device/amlogic/kvim-5-kernel/6.12/gki/boot-lz4.img
else
BOARD_PREBUILT_BOOTIMAGE := device/amlogic/kvim-5-kernel/5.15/gki/boot-lz4.img
endif
TARGET_NO_KERNEL := true
BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA4096
BOARD_AVB_BOOT_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3
else
TARGET_NO_KERNEL ?= false
endif
else
TARGET_NO_KERNEL ?= false
endif

AB_OTA_UPDATER :=true
BOARD_USES_VENDOR_DLKMIMAGE := true
BOARD_USES_ODM_DLKMIMAGE := true
BOARD_USES_SYSTEM_DLKMIMAGE := true

ifeq ($(AB_OTA_UPDATER),true)
AB_OTA_PARTITIONS := $(filter-out boot,$(AB_OTA_PARTITIONS))
BUILDING_VENDOR_BOOT_IMAGE ?= true
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
endif

PRODUCT_USE_DYNAMIC_PARTITIONS := true
#BOARD_BUILD_SYSTEM_ROOT_IMAGE := true

#########Support compiling out encrypted zip/aml_upgrade_package.img directly
#PRODUCT_BUILD_SECURE_BOOT_IMAGE_DIRECTLY := true
ifeq ($(PRODUCT_BUILD_SECURE_BOOT_IMAGE_DIRECTLY),true)
PRODUCT_AML_SECUREBOOT_USERKEY := ./bootloader/uboot-repo/bl33/board/v2019/amlogic/kvim-5_pxp_v1/aml-user-key.sig
PRODUCT_AML_SECUREBOOT_SIGNTOOL := ./bootloader/uboot-repo/fip/a9/aml_encrypt_a9
PRODUCT_AML_SECUREBOOT_SIGNBOOTLOADER := $(PRODUCT_AML_SECUREBOOT_SIGNTOOL) --bootsig \
                                         --amluserkey $(PRODUCT_AML_SECUREBOOT_USERKEY) \
                                         --aeskey enable
PRODUCT_AML_SECUREBOOT_SIGNIMAGE := $(PRODUCT_AML_SECUREBOOT_SIGNTOOL) --imgsig \
                                    --amluserkey $(PRODUCT_AML_SECUREBOOT_USERKEY)
PRODUCT_AML_SECUREBOOT_SIGBIN := $(PRODUCT_AML_SECUREBOOT_SIGNTOOL) --binsig \
                                 --amluserkey $(PRODUCT_AML_SECUREBOOT_USERKEY)
endif #ifeq ($(PRODUCT_BUILD_SECURE_BOOT_IMAGE_DIRECTLY),true)

#########Support compiling out encrypted zip/aml_upgrade_package.img directly with Aml_Linux_SecureBootV3_SignTool
BOARD_AML_SECUREBOOT_KEY_DIR := ./bootloader/uboot-repo/bl33/v2019/board/amlogic/kvim-5_pxp_v1/aml-key
BOARD_AML_SECUREBOOT_SOC_TYPE := kvim-5

#################################################################
#
#                                                Dm-Verity
#
#########################################################################
#TARGET_USE_SECURITY_DM_VERITY_MODE_WITH_TOOL := true

#########################################################################
#
#                      WiFi and Bluetooth
#
#########################################################################
include vendor/amlogic/common/wifi_bt/wifi/configs/wifi.mk
BOARD_HAVE_BLUETOOTH := true
include vendor/amlogic/common/wifi_bt/bluetooth/configs/bluetooth.mk

#########################################################################
#
# Audio
#
#########################################################################
BOARD_ALSA_AUDIO=tiny
BOARD_HAVE_HARDWARE_EQDRC_AUGE := true
SOONG_CONFIG_NAMESPACES += android_hardware_audio
SOONG_CONFIG_android_hardware_audio += \
         run_64bit
SOONG_CONFIG_android_hardware_audio_run_64bit := true
GEN_AUDIO_POLICY_DURING_BUILD_TIME := true
include device/amlogic/common/audio.mk

#########################################################################
#
#                      GDC
#
#########################################################################
BOARD_GDC_LIB := true
USE_DEWARP_V2 := true

ifeq ($(BOARD_GDC_LIB),true)
PRODUCT_PACKAGES += libgdc libdewarp
DEWARP_DIR := vendor/amlogic/common/system/libgdc/dewarp
DEWARP_PATCHED := $(DEWARP_DIR)/.dewarp_patched_v2
ifeq ($(USE_DEWARP_V2),true)
ifeq (,$(wildcard $(DEWARP_PATCHED)))
$(shell cp -f \
    $(DEWARP_DIR)/lib_v2/32/libdewarp.so \
    $(DEWARP_DIR)/lib/32/libdewarp.so)
$(shell cp -f \
    $(DEWARP_DIR)/lib_v2/64/libdewarp.so \
    $(DEWARP_DIR)/lib/64/libdewarp.so)
$(shell touch $(DEWARP_PATCHED))
endif
endif
endif

# GDC firmware algorithm(kernel module) support, for dynamic calculation and loading.
#
#########################################################################
BOARD_GDC_FW_BUILTIN := true

ifeq ($(BOARD_GDC_FW_BUILTIN),true)
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/gdc,$(TARGET_COPY_OUT_VENDOR)/lib/firmware/gdc)
endif

# GDC firmware algorithm(kernel module) support, for dynamic calculation and loading.
#
#########################################################################
BOARD_GDC_FW_CALC := true

ifeq ($(BOARD_GDC_FW_CALC),true)
    GDC_FW_MODULE := true
endif

#########################################################################
#
#  PlayReady DRM
#
#########################################################################
#export BOARD_PLAYREADY_LEVEL=1 for PlayReady+OPTEE+TVP

#########################################################################
#
#  Verimatrix DRM
#
##########################################################################
#verimatrix web
BUILD_WITH_VIEWRIGHT_WEB := false
#verimatrix stb
BUILD_WITH_VIEWRIGHT_STB := false

#########################################################################

#########################################################################
#
#  WifiDisplay
#
##########################################################################
ifeq ($(BOARD_COMPILE_ATV), false)
BUILD_WITH_MIRACAST := true
endif

########################################################################
#
#                          Audio License Decoder
#  Dolby license:
#  TARGET_DOLBY_VERSION: use to control the dolby version
#  ms12_v2: support ms12 v2.4
#  ms12_v1: support ms12 v1.3
#  ddp_only: only support ddp decoder
#  non_dolby: not support dolby decoder
#
#  DTS license:
#  TARGET_DTS_VERSION: use to control the dts version
#  dtshd: support dts hd decoder
#  non_dts: not support dts decoder
########################################################################
TARGET_DOLBY_VERSION ?= non_dolby
ifeq ($(TARGET_DOLBY_VERSION), ms12_v2)
    TARGET_BUILD_DOLBY_MS12_V2 := true
else ifeq ($(TARGET_DOLBY_VERSION), ms12_v1)
    TARGET_BUILD_DOLBY_MS12_V1 := true
else ifeq ($(TARGET_DOLBY_VERSION), ddp_only)
    TARGET_BUILD_DOLBY_DDP := true
else
    TARGET_BUILD_DOLBY_DDP := flase
endif

TARGET_DTS_VERSION ?= dtshd

########################################################################
#  This control decide whether it need to be compatible
#  between ms12_v2 and non_dolby version
########################################################################

TARGET_INSTALL_DOLBY_MS12_V2 :=true

TARGET_BUILD_IPSP := true
#################################################################################
#
#  DEFAULT LOWMEMORYKILLER CONFIG
#
#################################################################################
BUILD_WITH_LOWMEM_COMMON_CONFIG := true

BOARD_USES_USB_PM := true

#################################################################################
#
#  DEFAULT REMOVE live tv feature:android.software.live_tv for A311Y3_AN400
#
#################################################################################
BUILD_WITH_SOC_TYPE_A311Y3 := true

#########################################################################
#
#           OEM Partitions based dynamic fingerprint
#
#########################################################################
BOARD_USES_DYNAMIC_FINGERPRINT ?= true

########################################################################
#
#                        dsp_util
#
########################################################################

$(call inherit-product, vendor/amlogic/common/dsp/dsp_util.mk)

#########################################################################
#
#                                     TB detect
#
#########################################################################
#$(call inherit-product, device/amlogic/common/tb_detect.mk)

ifeq ($(AB_OTA_UPDATER),true)
my_src_fstab := fstab.ab
else
my_src_fstab := fstab.system
endif

ifeq ($(BOARD_USES_DYNAMIC_FINGERPRINT),true)
my_src_fstab := $(my_src_fstab)_oem
endif

ifeq ($(LAUNCH_VERSION),U)
my_src_fstab := fstab.ab_34
endif

ifeq ($(LAUNCH_VERSION),T)
my_src_fstab := fstab.ab_33
endif

my_dst_fstab := $(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.amlogic

PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/$(my_src_fstab).amlogic:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.amlogic \
    device/amlogic/$(PRODUCT_DIR)/$(my_src_fstab).amlogic:$(my_dst_fstab)

TARGET_RECOVERY_FSTAB ?= device/amlogic/common/recovery/recovery_f2fs.fstab

$(call inherit-product, device/amlogic/common/media.mk)

#GPU_HW_VERSION=r0p1
include device/amlogic/common/gpu/krake-user-arm64.mk

ifeq ($(TARGET_BUILD_TABLET),true)
include device/amlogic/common/products/tablet/kvim-5/kvim-5.mk
else
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
include device/amlogic/common/products/mbox/kvim-5/kvim-5.mk
else
include device/amlogic/common/products/tv/kvim-5/kvim-5.mk
endif
endif

########################################################################
#
##                            CLOSE KO
#
#########################################################################
KERNEL_IMAGE_TYPE := kernel_aarch64

ifneq ($(KERNEL_A32_SUPPORT),true)
	ifeq ($(TARGET_BUILD_KERNEL_VERSION),5.15)
		ifneq ($(wildcard device/amlogic/$(PRODUCT_DIR)-kernel/5.15/project.mk),)
		include device/amlogic/$(PRODUCT_DIR)-kernel/5.15/project.mk
		endif
	else
		ifneq ($(wildcard device/amlogic/$(PRODUCT_DIR)-kernel/6.12/project.mk),)
		include device/amlogic/$(PRODUCT_DIR)-kernel/6.12/project.mk
		endif
	endif
else
	ifeq ($(TARGET_BUILD_KERNEL_VERSION),5.15)
		ifneq ($(wildcard device/amlogic/$(PRODUCT_DIR)-kernel/32/5.15/project.mk),)
		include device/amlogic/$(PRODUCT_DIR)-kernel/32/5.15/project.mk
		endif
	endif
endif

ifneq ($(KASAN_ENABLED),true)
CLOSE_KO_DIR := normal
else
CLOSE_KO_DIR := kasan
endif

ifeq ($(TARGET_BUILD_KERNEL_VERSION),5.15)
CLOSE_KO_DIR := $(CLOSE_KO_DIR)/common14-5.15
else
CLOSE_KO_DIR := $(CLOSE_KO_DIR)/common16-6.12
endif

ifneq ($(KERNEL_A32_SUPPORT),true)
ifeq ($(KERNEL_IMAGE_TYPE),kernel_aarch64_tv)
CLOSE_KO_DIR := $(CLOSE_KO_DIR)/A64_tv
else
CLOSE_KO_DIR := $(CLOSE_KO_DIR)/A64
endif
else
CLOSE_KO_DIR := $(CLOSE_KO_DIR)/A32
endif

#dnlp
DNLP_MODULE := true
include device/amlogic/common/prebuilt_modules/video_algorithm/dnlp/$(CLOSE_KO_DIR)/dnlp.mk

#hdr10_tmo
HDR10_TMO_MODULE := true
include device/amlogic/common/prebuilt_modules/video_algorithm/hdr10_tmo/$(CLOSE_KO_DIR)/hdr10_tmo.mk

#fbc
SOFT_AFBC_MODULE := true
include device/amlogic/common/prebuilt_modules/soft_afbc/$(CLOSE_KO_DIR)/soft_afbc.mk

ifeq ($(TARGET_BUILD_LIVETV),true)
#tuner
#TUNER_MODULE := cxd2856
#include device/amlogic/common/prebuilt_modules/tuner/tuner.mk

#cuva
CUVA_MODULE := true
include device/amlogic/common/prebuilt_modules/video_algorithm/cuva/$(CLOSE_KO_DIR)/cuva.mk
endif

ifeq ($(BOARD_GDC_FW_CALC),true)
include device/amlogic/common/prebuilt_modules/video_algorithm/gdc/$(CLOSE_KO_DIR)/gdc.mk
endif

#########################################################################
#
##                                     Auto Patch
#                          must put in the end of mk files
##########################################################################
include $(wildcard vendor/amlogic/common/pre_submit_for_google/Android.mk)
include $(wildcard vendor/amlogic/common/auto_patch/Android.mk)

#ISP
PRODUCT_PACKAGES += libisp5aml
ifeq ($(CAMERA_DPTZ),true)
PRODUCT_PACKAGES += libnnsdk
endif
#CVE
PRODUCT_PACKAGES += libcvev2

#Camera2
ifeq ($(BOARD_COMPILE_ATV), true)
	PRODUCT_PACKAGES += Camera2
endif
#########################################################################
#
#                  ueventd parallel restorecon dirs
#
#
#########################################################################
PRODUCT_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/ueventd.parallel.rc:$(TARGET_COPY_OUT_ODM)/etc/ueventd.rc

#amlogic light
BOARD_ENABLE_LIGHT_CONTROL := true

########################################################################
#
##                          AVSync Tune Property
#
#########################################################################
include device/amlogic/kvim-5/AVSync.mk

########################################################################
#
##                          AVF
#
#########################################################################
$(call inherit-product, packages/modules/Virtualization/apex/product_packages.mk)

########################################################################
#
##                          Turbowhiteboard
#
#########################################################################
ifneq ($(BOARD_COMPILE_HDMITX_ONLY), true)
ifeq ($(LAUNCH_VERSION),B)
include vendor/amlogic/reference/prebuilt/TurboWhiteboard/whiteboard.device.mk
endif
endif

#Tvdata config
ifneq ($(filter V B,$(LAUNCH_VERSION)),)
BOARD_USES_TVDATAIMAGE := true
TVDATACONFIG_FILES := \
     device/amlogic/$(PRODUCT_DIR)/tvdata/*
endif

# EArc Hal
PRODUCT_SUPPORT_CEC_EARC?=true
ifeq ($(PRODUCT_SUPPORT_CEC_EARC), true)
PRODUCT_PACKAGES += \
    android.hardware.tv.hdmi.earc-service.droidlogic
endif

# Hdmi Input Switch Hal
PRODUCT_SUPPORT_HDMI_INPUT_SWITCH?=true
ifeq ($(PRODUCT_SUPPORT_HDMI_INPUT_SWITCH), true)
PRODUCT_PACKAGES += \
    vendor.amlogic.hardware.hdmi.inputswitch-service.droidlogic
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.tv.hdmi.port.extension.en=1
PRODUCT_PACKAGES +=  \
    libhdmi_input_switch_bridge
endif

# Disable Scudo outside of eng builds to save RAM.
ifeq (,$(filter eng, $(TARGET_BUILD_VARIANT)))
PRODUCT_DISABLE_SCUDO := true
MALLOC_LOW_MEMORY := true
endif

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hdmi.cec_device_types=playback_device \
    ro.hdmi.device_type=4 \
    ro.vendor.hdmi.auto_otp=true \
    ro.config.media_vol_steps=25
#overlay for seamless switch
PRODUCT_PACKAGES += \
    MatchContentOverlay
endif

PRODUCT_PACKAGES += wl

PRODUCT_PACKAGES += \
	FactoryTest \
	SchPwrOnOff \
	KSettings \
	SoundRecorder \
	Chrome

PRODUCT_PROPERTY_OVERRIDES += \
        ro.build.display.id=vim-5-android-16-v$(shell date +%y%m%d) \
        ro.build.fingerprint=OnePlus/OnePlus6/OnePlus6:8.1.0/OPM1.171019.011/06140300:user/release-keys

# add EM06 4G
PRODUCT_PROPERTY_OVERRIDES += ro.telephony.default_network=9
PRODUCT_PACKAGES += \
    dhcptool \
    TeleService \
    TelephonyProvider \
	libhwbinder.vendor \
	android.hardware.radio@1.2.vendor \
	android.hardware.radio@1.3.vendor \
	android.hardware.radioG1.4.vendor \
	android.hardware.radio@1.5.vendor \
	android.hardware.radio.config@1.1.vendor \
	android.hardware.radio.config@1.2.vendor \
	android.hardware.secure element@1.0.vendor \
	android.hardware.secure element@1.1.vendor \
	android.hardware.secure element@1.2.vendor \
	android.hardware.radio.deprecated@1.0.vendor \
	libhidltransport.vendor

PRODUCT_COPY_FILES += \
    device/amlogic/kvim-5/ril/libquectel-ril/ip-up:system/etc/ppp/ip-up \
    device/amlogic/kvim-5/ril/libquectel-ril/ip-down:system/etc/ppp/ip-down \
    device/amlogic/kvim-5/ril/apns-conf.xml:system/etc/apns-conf.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:vendor/etc/permissions/android.hardware.telephony.gsm.xml

PRODUCT_PACKAGES += \
    chat \
    rild \
    libril \
    librilutils \
    libquectel-ril

## GPS HAL
#PRODUCT_COPY_FILES += \
#	device/amlogic/kvim-5/ril/gps_cfg.inf:vendor/etc/gps_cfg.inf
#
#PRODUCT_PACKAGES += \
#    gps.default
#
##gnss hal
#PRODUCT_PACKAGES += \
#    android.hardware.gnss@1.0 \
#    android.hardware.gnss@1.0-impl \
#    android.hardware.gnss@1.0-service

#add end

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
PRODUCT_PROPERTY_OVERRIDES += ro.lockscreen.disable.default=true
