CUSTOM_IMAGE_MOUNT_POINT := oem
ifeq ($(TARGET_BUILD_KERNEL_4_9),true)
CUSTOM_IMAGE_PARTITION_SIZE := 14680064
else
CUSTOM_IMAGE_PARTITION_SIZE := 31457280
endif
CUSTOM_IMAGE_FILE_SYSTEM_TYPE := ext4
CUSTOM_IMAGE_DICT_FILE := device/amlogic/kvim-5/oem/oem_dict.txt
CUSTOM_IMAGE_SELINUX := true

ifeq ($(TARGET_BUILD_GMS), true)
CUSTOM_IMAGE_COPY_FILES := device/amlogic/kvim-5/oem/oem_gms.prop:oem.prop
else
CUSTOM_IMAGE_COPY_FILES := device/amlogic/kvim-5/oem/oem.prop:oem.prop
endif

ifeq ($(TARGET_BUILD_OEM_WITH_LICENSE_FILES), true)

ifneq ($(wildcard vendor/amlogic/restricted_libs/hdcp_tx22),)
CUSTOM_IMAGE_COPY_FILES += \
    vendor/amlogic/restricted_libs/hdcp_tx22/firmware.le:etc/firmware/firmware.le
endif

ifeq ($(TARGET_BUILD_WITH_DOVI),true)
CUSTOM_IMAGE_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/dovi.ko:overlay/dovi.ko \
    device/amlogic/$(PRODUCT_DIR)/dovi_fw.bin:firmware/dovi_fw.bin

ifeq ($(TARGET_VENDOR_H264_C2_SUPPORT), true)
CUSTOM_IMAGE_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_avc.xml:/etc/media_codecs_amdolby_vision_avc.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_avc.xml:/etc/media_codecs_performance_amdolby_vision_avc.xml
endif
ifeq ($(TARGET_VENDOR_H265_C2_SUPPORT), true)
CUSTOM_IMAGE_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_hevc.xml:/etc/media_codecs_amdolby_vision_hevc.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_hevc.xml:/etc/media_codecs_performance_amdolby_vision_hevc.xml
endif
ifeq ($(TARGET_VENDOR_AV1_C2_SUPPORT), true)
CUSTOM_IMAGE_COPY_FILES += \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_amdolby_vision_av1.xml:/etc/media_codecs_amdolby_vision_av1.xml \
    device/amlogic/$(PRODUCT_DIR)/files/video/dolby_vision/media_codecs_performance_amdolby_vision_av1.xml:/etc/media_codecs_performance_amdolby_vision_av1.xml
endif
endif ### end for TARGET_BUILD_WITH_DOVI

include device/amlogic/common/audio/oem.mk
endif # TARGET_BUILD_OEM_WITH_LICENSE_FILES
