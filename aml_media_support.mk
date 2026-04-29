# Copyright (C) 2025 Amlogic Inc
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

#### This file is used build configuration for all hw decoder format


#########################################################################
#
#                     media H264
#
#########################################################################
TARGET_VENDOR_MEDIA_H264_SUPPORT := true

#########################################################################
#
#                     Codec2 H264
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_H264_SUPPORT), true)
    TARGET_VENDOR_H264_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_H264_SUPPORT), false)
    TARGET_VENDOR_H264_C2_SUPPORT := false
else
    TARGET_VENDOR_H264_C2_SUPPORT ?= true
endif


#########################################################################
#
#                     media H265
#
#########################################################################
TARGET_VENDOR_MEDIA_H265_SUPPORT := true

#########################################################################
#
#                     Codec2 H265
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_H265_SUPPORT), true)
    TARGET_VENDOR_H265_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_H265_SUPPORT), false)
    TARGET_VENDOR_H265_C2_SUPPORT := false
else
    TARGET_VENDOR_H265_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media vp9
#
#########################################################################
TARGET_VENDOR_MEDIA_VP9_SUPPORT := true

#########################################################################
#
#                     Codec2 vp9
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_VP9_SUPPORT), true)
    TARGET_VENDOR_VP9_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_VP9_SUPPORT), false)
    TARGET_VENDOR_VP9_C2_SUPPORT := false
else
    TARGET_VENDOR_VP9_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media av1
#
#########################################################################
TARGET_VENDOR_MEDIA_AV1_SUPPORT := true

#########################################################################
#
#                     Codec2 av1
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_AV1_SUPPORT), true)
    TARGET_VENDOR_AV1_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_AV1_SUPPORT), false)
    TARGET_VENDOR_AV1_C2_SUPPORT := false
else
    TARGET_VENDOR_AV1_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media mpeg2
#
#########################################################################
TARGET_VENDOR_MEDIA_MPEG2_SUPPORT := true

#########################################################################
#
#                     Codec2 mpeg2
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_MPEG2_SUPPORT), true)
    TARGET_VENDOR_MPEG2_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_MPEG2_SUPPORT), false)
    TARGET_VENDOR_MPEG2_C2_SUPPORT := false
else
    TARGET_VENDOR_MPEG2_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media mpeg4
#
#########################################################################
TARGET_VENDOR_MEDIA_MPEG4_SUPPORT := true

#########################################################################
#
#                     Codec2 mpeg4
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_MPEG4_SUPPORT), true)
    TARGET_VENDOR_MPEG4_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_MPEG4_SUPPORT), false)
    TARGET_VENDOR_MPEG4_C2_SUPPORT := false
else
    TARGET_VENDOR_MPEG4_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media mjpeg
#
#########################################################################
TARGET_VENDOR_MEDIA_MJPEG_SUPPORT := true

#########################################################################
#
#                     Codec2 mjpeg
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_MJPEG_SUPPORT), true)
    TARGET_VENDOR_MJPEG_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_MJPEG_SUPPORT), false)
    TARGET_VENDOR_MJPEG_C2_SUPPORT := false
else
    TARGET_VENDOR_MJPEG_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media vc1
#
#########################################################################
TARGET_VENDOR_MEDIA_VC1_SUPPORT := true

#########################################################################
#
#                     Codec2 vc1
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_VC1_SUPPORT), true)
    TARGET_VENDOR_VC1_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_VC1_SUPPORT), false)
    TARGET_VENDOR_VC1_C2_SUPPORT := false
else
    TARGET_VENDOR_VC1_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media wmv3
#
#########################################################################
TARGET_VENDOR_MEDIA_WMV3_SUPPORT := true

#########################################################################
#
#                     Codec2 wmv3
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_WMV3_SUPPORT), true)
    TARGET_VENDOR_WMV3_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_WMV3_SUPPORT), false)
    TARGET_VENDOR_WMV3_C2_SUPPORT := false
else
    TARGET_VENDOR_WMV3_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media avs
#
#########################################################################
TARGET_VENDOR_MEDIA_AVS_SUPPORT := true

#########################################################################
#
#                     Codec2 avs
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_AVS_SUPPORT), true)
    TARGET_VENDOR_AVS_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_AVS_SUPPORT), false)
    TARGET_VENDOR_AVS_C2_SUPPORT := false
else
    TARGET_VENDOR_AVS_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media avs2
#
#########################################################################
TARGET_VENDOR_MEDIA_AVS2_SUPPORT := true

#########################################################################
#
#                     Codec2 avs2
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_AVS2_SUPPORT), true)
    TARGET_VENDOR_AVS2_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_AVS2_SUPPORT), false)
    TARGET_VENDOR_AVS2_C2_SUPPORT := false
else
    TARGET_VENDOR_AVS2_C2_SUPPORT ?= true
endif

#########################################################################
#
#                     media avs3
#
#########################################################################
TARGET_VENDOR_MEDIA_AVS3_SUPPORT := true

#########################################################################
#
#                     Codec2 avs3
#
#########################################################################
ifeq ($(TARGET_VENDOR_MEDIA_AVS3_SUPPORT), true)
    TARGET_VENDOR_AVS3_C2_SUPPORT := true
else ifeq ($(TARGET_VENDOR_MEDIA_AVS3_SUPPORT), false)
    TARGET_VENDOR_AVS3_C2_SUPPORT := false
else
    TARGET_VENDOR_AVS3_C2_SUPPORT ?= true
endif
