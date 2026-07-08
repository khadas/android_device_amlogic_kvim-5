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

PRODUCT_DIR := akee

ifneq ($(ANDROID_BUILD_TYPE), 64)
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_SMP := true
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := cortex-a76
else
ifeq ($(ANDROID_64_BIT_ONLY), true)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := cortex-a76
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_SMP := true

TARGET_SUPPORTS_32_BIT_APPS := false
TARGET_SUPPORTS_64_BIT_APPS := true
else
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := cortex-a76
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_SMP := true

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_VARIANT := cortex-a76
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi

TARGET_SUPPORTS_32_BIT_APPS := true
TARGET_SUPPORTS_64_BIT_APPS := true
endif
endif

TARGET_USES_64_BIT_BINDER := true

TARGET_NO_BOOTLOADER ?= false
TARGET_NO_RADIOIMAGE := true

TARGET_BOARD_PLATFORM := a9
TARGET_BOOTLOADER_BOARD_NAME := a9

# Graphics & Display

TARGET_APP_LAYER_USE_CONTINUOUS_BUFFER := true
USE_HWC2 := true

# 1.device type [MID | MBOX | TV]
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
SYSTEMCONTROL_DISPLAY_TYPE := TV
else
SYSTEMCONTROL_DISPLAY_TYPE := MID
endif

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
GPU_USE_OPENCL := -opencl
endif

# ============================================================
# HDMI TX only
#
# HDMI is the only display and works as primary display.
# ============================================================
ifeq ($(BOARD_HWC_DISPLAY_TOPOLOGY), hdmi_only)

HWC_DISPLAY_NUM := 1

HWC_PRIMARY_CONNECTOR_TYPE := hdmi-only

HWC_ENABLE_PRIMARY_HOTPLUG := true
HWC_ENABLE_SEAMLESS_MODE_SWITCH := true
HWC_ENABLE_REAL_MODE := true

HWC_PRIMARY_FRAMEBUFFER_WIDTH := 1920
HWC_PRIMARY_FRAMEBUFFER_HEIGHT := 1080

HWC_ENABLE_DRM_HOTPLUG_UEVENT := true

HWC_HDMI_FRAC_MODE := 2

BOARD_RESOLUTION_RATIO := 1080

$(warning HWC display topology: hdmi_only)

# ============================================================
# Panel only
#
# Panel is the only display and works as primary display.
# ============================================================
else ifeq ($(BOARD_HWC_DISPLAY_TOPOLOGY), panel_only)

HWC_DISPLAY_NUM := 1

HWC_PRIMARY_CONNECTOR_TYPE := VBYONE-A

HWC_ENABLE_PRIMARY_HOTPLUG := false
HWC_ENABLE_SEAMLESS_MODE_SWITCH := true
HWC_ENABLE_REAL_MODE := true

HWC_PRIMARY_FRAMEBUFFER_WIDTH := 3840
HWC_PRIMARY_FRAMEBUFFER_HEIGHT := 2160

BOARD_RESOLUTION_RATIO := 2160

$(warning HWC display topology: panel_only)


# ============================================================
# Dual display: panel primary + HDMI external
#
# Panel is primary display.
# HDMI is external display.
# ============================================================
else ifeq ($(BOARD_HWC_DISPLAY_TOPOLOGY), panel_primary_hdmi_extend)
HWC_ENABLE_DISPLAY_BRIGHTNESS := true

HWC_DISPLAY_NUM := 2
HWC_PIPELINE := dual

HWC_PRIMARY_CONNECTOR_TYPE := VBYONE-A
HWC_EXTEND_CONNECTOR_TYPE := hdmi-dp

HWC_PRIMARY_FRAMEBUFFER_WIDTH := 3840
HWC_PRIMARY_FRAMEBUFFER_HEIGHT := 2160
HWC_EXTEND_FRAMEBUFFER_WIDTH := 1920
HWC_EXTEND_FRAMEBUFFER_HEIGHT := 1080

HWC_ENABLE_PRIMARY_HOTPLUG := false
HWC_ENABLE_REAL_MODE := false

HWC_DYNAMIC_SWITCH_VIU := false
HWC_ENABLE_HAL_VIRTUALDISPLAY := true
ENABLE_HWC_READBACK := true
HWC_ENABLE_LOOPBACK_MIRROR_DISPLAY := true

HWC_ENABLE_DRM_HOTPLUG_UEVENT := true

BOARD_RESOLUTION_RATIO := 2160

$(warning HWC display topology: panel_primary_hdmi_extend)


# ============================================================
# Dual display: HDMI primary + panel external
#
# HDMI is primary display.
# Panel is external display.
# ============================================================
else ifeq ($(BOARD_HWC_DISPLAY_TOPOLOGY), hdmi_primary_panel_extend)

HWC_DISPLAY_NUM := 2
HWC_PIPELINE := dual

HWC_PRIMARY_CONNECTOR_TYPE := HDMI-A
HWC_EXTEND_CONNECTOR_TYPE := VBYONE-A

HWC_PRIMARY_FRAMEBUFFER_WIDTH := 3840
HWC_PRIMARY_FRAMEBUFFER_HEIGHT := 2160
HWC_EXTEND_FRAMEBUFFER_WIDTH := 1920
HWC_EXTEND_FRAMEBUFFER_HEIGHT := 1080

HWC_ENABLE_PRIMARY_HOTPLUG := true
HWC_ENABLE_SEAMLESS_MODE_SWITCH := true
HWC_ENABLE_REAL_MODE := true

HWC_DYNAMIC_SWITCH_VIU := false
HWC_ENABLE_HAL_VIRTUALDISPLAY := false
HWC_ENABLE_LOOPBACK_MIRROR_DISPLAY := false

HWC_ENABLE_DRM_HOTPLUG_UEVENT := true

HWC_HDMI_FRAC_MODE := 2

BOARD_RESOLUTION_RATIO := 2160

$(warning HWC display topology: hdmi_primary_panel_extend)

# ============================================================
# Invalid topology fallback
# This branch should never be reached because topology is checked above.
# Keep it here to avoid silent misconfiguration.
# ============================================================
else

$(error No matched HWC display topology: BOARD_HWC_DISPLAY_TOPOLOGY=$(BOARD_HWC_DISPLAY_TOPOLOGY))

endif

#HWC_ENABLE_SECURE_LAYER_PROCESS := true
#HWC_DISABLE_CURSOR_PLANE := true
#disable hwc uvm dettach
HWC_ENABLE_PRE_DISPLAY_CALIBRATE := false
HWC_UVM_DETTACH := false
HWC_ENABLE_DEFAULT_HDR_CAPABILITIES := true
HWC_ENABLE_WHITEBOARD_API := true
HWC_VIDEO_AIPQ := true
HWC_VIDEO_DI := true
SUPPORT_DISPLAY_OFFSET ?= true

include hardware/amlogic/gralloc/gralloc.device.mk

include hardware/amlogic/hwcomposer/hwcomposer.device.mk

include hardware/amlogic/camera/v3/camera.device.mk

#DSP
NUM_DSP := 1

# Camera
USE_CAMERA_STUB := false
BOARD_HAVE_FRONT_CAM := false
BOARD_HAVE_BACK_CAM := false
BOARD_USE_USB_CAMERA := true
IS_CAM_NONBLOCK := true
BOARD_HAVE_FLASHLIGHT := false
BOARD_HAVE_HW_JPEGENC := true
CAMERA_DEWARP_ENABLE := true
CAMERA_DPTZ := false
CAMERA_SUPPORT_HW_JPEG := false
CAMERA_MAINTAIN_FD_ENABLE := false
CAMERA_ISP5_ENABLE := true
ifneq ($(TARGET_BUILD_GMS), true)
CAMERA_LOW_LATENCY := true
endif # endif for gms

TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

BOARD_USERDATAIMAGE_PARTITION_SIZE := 576716800
BOARD_FLASH_BLOCK_SIZE := 4096

BOARD_EROFS_COMPRESSOR := eamfc2
BOARD_EROFS_PCLUSTER_SIZE := 16384

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USES_VENDORIMAGE := true
TARGET_COPY_OUT_VENDOR := vendor

#BOARD_SYSTEMSDK_VERSIONS := 34

BOARD_ROOT_EXTRA_FOLDERS += odm

BUILDING_SYSTEM_EXT_IMAGE := true
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_SYSTEM_EXT := system_ext

BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864

BOARD_ODM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_ODM_EXTIMAGE_PARTITION_SIZE := 15728640
BOARD_AVB_ODM_EXT_PARTITION_SIZE := 16777216
BOARD_AVB_ODM_EXT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
ifeq ($(PRODUCT_USE_BRAND_AVB_KEY),true)
BOARD_AVB_ODM_EXT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_ODM_EXT_KEY_PATH := device/amlogic/common/tools/avb_key/rsa_amlogic_2048.pem
else
BOARD_AVB_ODM_EXT_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_ODM_EXT_ALGORITHM := SHA256_RSA4096
endif
BOARD_AVB_ODM_EXT_ROLLBACK_INDEX_LOCATION := 5

ifeq ($(BOARD_USES_TVDATAIMAGE),true)
BOARD_TVDATAIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_TVDATAIMAGE_PARTITION_SIZE := 25165824
endif

ifeq ($(PRODUCT_USE_DYNAMIC_PARTITIONS), true)
ifeq ($(LAUNCH_VERSION),T)
BOARD_SUPER_PARTITION_SIZE := 2306867200
else
ifneq ($(TARGET_BUILD_GMS), true)
BOARD_SUPER_PARTITION_SIZE := 3355443200
else
BOARD_SUPER_PARTITION_SIZE := 4194304000
endif # endif for gms
endif # endif for LAUNCH_VERSION T
BOARD_BUILD_SUPER_IMAGE_BY_DEFAULT := false

BOARD_SUPER_PARTITION_GROUPS := amlogic_dynamic_partitions

#dynamic partition size need less than super partition size
#reserve 10M
ifeq ($(LAUNCH_VERSION),T)
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_SIZE := 2296381440
else
ifneq ($(TARGET_BUILD_GMS), true)
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_SIZE := 3344957440
else
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_SIZE := 4183818240
endif # endif for gms
endif # endif for LAUNCH_VERSION T

BOARD_AMLOGIC_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product odm
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_PARTITION_LIST += system_ext

BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_PARTITION_LIST += vendor_dlkm
BOARD_AVB_VENDOR_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_PARTITION_LIST += system_dlkm
BOARD_AVB_SYSTEM_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

BOARD_ODM_DLKMIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm
BOARD_AMLOGIC_DYNAMIC_PARTITIONS_PARTITION_LIST += odm_dlkm
BOARD_AVB_ODM_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

ifeq ($(BUILDING_INIT_BOOT_IMAGE),true)
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_AVB_INIT_BOOT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
endif

BOARD_EXT4_SHARE_DUP_BLOCKS := true

BOARD_KERNEL_CMDLINE += bootconfig
BOARD_BOOTCONFIG += androidboot.dynamic_partitions=true

BOARD_INCLUDE_DTB_IN_BOOTIMG ?= true
endif

ifeq ($(BUILD_WITH_UDC), true)
BOARD_ROOT_EXTRA_FOLDERS += metadata
endif

BOARD_ODMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USES_ODMIMAGE := true

BOARD_USES_METADATA_PARTITION := true

BOARD_USES_PRODUCTIMAGE := true
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_PRODUCT := product

BOARD_AVB_SYSTEM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_EXT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_PRODUCT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_VENDOR_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_ODM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

BOARD_RAMDISK_USE_LZ4 := true

BOARD_DTBIMAGE_PARTITION_SIZE := 258048

BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864

BOARD_DTBOIMG_PARTITION_SIZE := 2097152

BOARD_BOOTCONFIG += androidboot.dtbo_idx=0

# add androidboot.boot_devices for func GetBlockDeviceSymlinks
# to create a new link as /dev/block/by-name/xxx (partition names)
# Because avb Verified will open the path /dev/block/by-name/vbmeta
BOARD_BOOTCONFIG += androidboot.boot_devices=soc/fe08c000.mmc

# Android R will use uvm
BOARD_BOOTCONFIG += use_uvm=1

TARGET_SUPPORT_USB_BURNING_V2 := true
TARGET_AMLOGIC_RES_PACKAGE := device/amlogic/common/logo_img_files

USE_E2FSPROGS := true

BOARD_KERNEL_BASE := 0x0
BOARD_KERNEL_OFFSET := 0x2080000

BOARD_USES_GENERIC_AUDIO := false
BOARD_USES_ALSA_AUDIO := true
TARGET_USE_BLOCK_BASE_UPGRADE := true
TARGET_OTA_UPDATE_DTB := true

TARGET_COPY_OUT_ODM := odm

include device/amlogic/common/sepolicy.mk

WITH_DEXPREOPT := true
PRODUCT_FULL_TREBLE_OVERRIDE := true
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
TARGET_USES_MKE2FS := true

PRODUCT_USE_VNDK_OVERRIDE := true
BOARD_VNDK_VERSION := current
BOARD_BOOT_HEADER_VERSION := 4
BOARD_INCLUDE_RECOVERY_DTBO ?= true

ifeq ($(BUILDING_INIT_BOOT_IMAGE),true)
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)
endif

#disable mediatuner
PRODUCT_SUPPORTS_TUNER := false
#put here after all vendor configuration assigned evaluated.
include device/amlogic/common/soong_config/soong_config.mk

#########################################################################
#
#           OEM Partitions based dynamic fingerprint
#
#########################################################################
ifeq ($(BOARD_USES_DYNAMIC_FINGERPRINT),true)
#Building raw OEM images with "make custom_images"
PRODUCT_CUSTOM_IMAGE_MAKEFILES := \
    device/amlogic/akee/oem/oem.mk

#re-sign the raw ext4 OEM image
ifeq ($(filter $(MAKECMDGOALS),custom_images),)
BOARD_CUSTOMIMAGES_PARTITION_LIST := oem
endif
BOARD_AVB_OEM_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_OEM_ALGORITHM := SHA256_RSA4096
BOARD_AVB_OEM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_OEM_ROLLBACK_INDEX_LOCATION := 1
ifeq ($(TARGET_BUILD_KERNEL_VERSION),4.9)
BOARD_AVB_OEM_PARTITION_SIZE := 16777216
BOARD_AVB_OEM_IMAGE_LIST := \
    device/amlogic/akee/oem/oem_4.9/oem.img
else
BOARD_AVB_OEM_PARTITION_SIZE := 33554432
ifeq ($(TARGET_BUILD_GMS), true)
BOARD_AVB_OEM_IMAGE_LIST := \
    device/amlogic/akee/oem/oem_gms/oem.img
else
BOARD_AVB_OEM_IMAGE_LIST := \
    device/amlogic/akee/oem/oem.img
endif
endif

#Set the OEM partition mounting flag to Read Only
TARGET_RECOVERY_FSTYPE_MOUNT_OPTIONS := ext4=ro
#Building OTAs for OEM properties
OEM_OTA_CONFIG := device/amlogic/akee/oem/oem.prop
endif

ifeq ($(BOARD_USES_VBMETA_SYSTEM),true)
# Enable chain partition for system.
BOARD_AVB_VBMETA_SYSTEM := system system_ext
#ifeq ($(BOARD_USES_SYSTEM_DLKMIMAGE),true)
BOARD_AVB_VBMETA_SYSTEM += system_dlkm
#endif
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 2
endif

#GKI firstlist and blacklist modules
RAMDISK_KERNEL_MODULES_LOAD_FIRSTLIST :=

RAMDISK_KERNEL_MODULES_LOAD_BLACKLIST :=

BOARD_BOOTCONFIG += androidboot.hypervisor.vm.supported=1

# for device specific pseudo fs.
BOARD_SEPOLICY_DIRS += device/amlogic/akee/device_pseudo_fs_contexts

ifeq ($(SUPPORT_DISPLAY_OFFSET),true)
    $(warning SUPPORT_DISPLAY_OFFSET = $(SUPPORT_DISPLAY_OFFSET))
    $(call soong_config_set, amlogic_display_offset, support_display_offset, true)
endif

BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flag 0
