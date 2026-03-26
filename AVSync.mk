# Copyright (C) 2013 Amlogic Inc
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

###############################################################################
# Tune the AVSync
###############################################################################
ifeq ($(TARGET_DOLBY_VERSION), ms12_v2)
PRODUCT_PROPERTY_OVERRIDES += \
         vendor.media.audio.hal.ms12.tunnel.ddp_cvbs=40

PRODUCT_PROPERTY_OVERRIDES += \
         vendor.media.audio.hal.ms12.nontunnel.ddp=-40

PRODUCT_PROPERTY_OVERRIDES += \
         vendor.media.audio.hal.ms12.arc.ddp=50

PRODUCT_PROPERTY_OVERRIDES += \
         vendor.media.audio.hal.ms12.nontunnel.arc.ddp=20

PRODUCT_PROPERTY_OVERRIDES += \
         vendor.media.audio.hal.ms12.nontunnel.bypass=-20
endif

