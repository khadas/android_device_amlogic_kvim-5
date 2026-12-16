# Copyright (C) 2011 Amlogic Inc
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
###############################################################################

#if TV SOC as mbox
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.tv.soc.as.mbox=true
endif

#if SOC as mbox, gaming box need enable dptz
ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.camera.dptz.enable=true \
    vendor.camhal.dewarp.type=1 \
    vendor.camhal.use.dewarp.linear=false
endif
###############################################################################
# !!! This line of code needs to be on the last line.
# vendor_prop.mk defines the default prop values.
# if change the default values, need define prop above.

ifeq ($(TARGET_BUILD_TABLET), true)
$(call inherit-product, device/amlogic/common/products/tablet/kvim-5/vendor_prop.mk)
else
PRODUCT_VENDOR_PROPERTIES += \
    ro.oem.key1=ATV00100025

ifeq ($(BOARD_COMPILE_HDMITX_ONLY), true)
$(call inherit-product, device/amlogic/common/products/mbox/kvim-5/vendor_prop.mk)
else
$(call inherit-product, device/amlogic/common/products/tv/kvim-5/vendor_prop.mk)
endif
endif

#
#uncomment following to enable dual cam feature.used by cameraHAL.
#PRODUCT_PROPERTY_OVERRIDES += \
#     vendor.media.camera.dual = true \
#     vendor.media.camera.count = 2
#

###############################################################################
#    Please be care of this property which tell you the type of default remote
#    This is used for smoking test which is necessary to ATV/GTV project.
#    FORMAT :  RemoteType_RemoteName
#    RemoteType : IR    (only support IR)
#                 IR_BT (support IR and BT both, GTVS/ATV default type)
#                 BT    (only support BT, such as B12.)
#    RemoteName : Bt remote name,such as G20,B12
#    Example:
#             GTVS/ATV : IR_BT_G10
#                        IR_BT_G20
#                        BT_B12
#             ASOP     : IR_NONE
#
##############################################################################
ifneq ($(BOARD_COMPILE_ATV),false)
PRODUCT_PROPERTY_OVERRIDES += \
        sys.vendor.remote.type=BT_IR_RemoteG20_RCUG10C_RemoteG10_B25
else
PRODUCT_PROPERTY_OVERRIDES += \
    sys.vendor.remote.type=IR_NONE
endif

#map earc
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.media.support_earc=true

#PRODUCT_PROPERTY_OVERRIDES += \
#    ro.media.camera_preview.usemjpeg=1

PRODUCT_PROPERTY_OVERRIDES += \
    vendor.camera.pipeline.enable=true \
    vendor.camera.mipi.iobuffer=3 \
    vendor.camera.mipi.faceback=0

PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.hdmi.vdin.enable=true \
    vendor.media.hdmi.vdin.port=2 \
    vendor.media.hdmi.camera.faceback=true

PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.media_vol_default=75

PRODUCT_PROPERTY_OVERRIDES += \
    vendor.tv.need.preview_window=false

PRODUCT_PROPERTY_OVERRIDES += \
    vendor.camhal.usbsensor.use.dewarp=true

# 8K support
PRODUCT_PROPERTY_OVERRIDES += \
    media.resolution.limit.32bit=8192

#add the timeout time, avoid create failed
ifeq ($(BOARD_DM_TIMEOUT), true)
PRODUCT_PROPERTY_OVERRIDES += \
    apexd.config.dm_create.timeout=7000
endif

#for bt privacy
PRODUCT_PROPERTY_OVERRIDES += \
    bluetooth.core.gap.le.privacy.enabled=true

# bench
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.platform.need.bench.promote=true

ifneq ($(TARGET_BUILD_GMS), true)
# for SF performance
PRODUCT_PROPERTY_OVERRIDES += \
    debug.sf.auto_latch_unsignaled=false \
    debug.sf.always_latch_unsignaled=true
endif
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.c2.vdec.enable_avbcd=true

PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.c2.vdec.mffc.disable_for_8bit_out=true

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    bionic.linker.16kb.app_compat.enabled=true \
    pm.16kb.app_compat.disabled=false

#droidtvsettings modelist

ifneq ($(filter \
    panel_primary_hdmi_extend \
    hdmi_primary_panel_extend, \
    $(BOARD_HWC_DISPLAY_TOPOLOGY)),)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.extended.mode.enable=1

ifeq ($(BOARD_HWC_DISPLAY_TOPOLOGY),panel_primary_hdmi_extend)
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.extended.mode.display_ids=1
else
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.extended.mode.display_ids=0
endif

# Default enable external display
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.display.enable_on_connect.external=true
endif

#vrr config
PRODUCT_PROPERTY_OVERRIDES += \
     ro.vendor.platform.support.vrr=true

#vdec jpeg
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.c2.vdec.jpeg.support=true

# enable codec2 realloc buffer
PRODUCT_PROPERTY_OVERRIDES += \
   vendor.media.c2.vdec.clear.out.buf_realloc=true

# add prop for google video layer screencap to save 16MB memory
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.c2.vdec.high_perf_screenshot=true

# multiple secure playback
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.media.c2.vdec.inst.max_num_secure=9

#enable OTP
PRODUCT_PROPERTY_OVERRIDES += \
    vendor.camhal.otp.conv=true \
    vendor.camhal.otp.disable=false

