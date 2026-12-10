#
# Copyright (C) 2020 The Android Open Source Project
# Copyright (C) 2020 The TWRP Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Inherit from ASUS_Z01KD_1 device
$(call inherit-product, device/asus/Z01K/device.mk)

# Inherit from OrangeFox/TWRP common stuff (fox_11.0 vendor/twrp, patched by
# the OrangeFox sync script; the PitchBlack vendor/pb tree does not exist here).
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := Z01K
PRODUCT_NAME := twrp_Z01K
PRODUCT_BRAND := asus
PRODUCT_MODEL := ASUS_Z01KD
PRODUCT_MANUFACTURER := asus
PRODUCT_RELEASE_NAME := asus ASUS_Z01KD
