#
# Copyright (C) 2020 The Android Open Source Project
# Copyright (C) 2020 The TWRP Open Source Project
# Copyright (C) 2020 SebaUbuntu's TWRP device tree generator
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

DEVICE_PATH := device/asus/Z01K

# For building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
# arm64-only recovery: no TARGET_2ND_ARCH. With the source-built kernel and
# the prebuilt ramdisk libraries the image was 405,504 bytes over the
# 32 MiB recovery partition (33,959,936 > 33,554,432); the 32-bit compat
# libraries are not needed (recovery binary, qseecomd and keymaster
# prebuilts in this tree are all arm64).
TARGET_USES_64_BIT_BINDER := true

# Assert
TARGET_OTA_ASSERT_DEVICE := ASUS_Z01KD_1

# File systems
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
# ext4 only: the stock prebuilt recovery kernel has no F2FS support, so
# formatting /data as F2FS leaves it unmountable by recovery and ROM alike.
TARGET_USERIMAGES_USE_F2FS := false
TARGET_COPY_OUT_VENDOR := vendor

# Kernel
BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200,n8 androidboot.console=ttyMSM0 earlycon=msm_serial_dm,0xc170000 androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x37 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 sched_enable_hmp=1 sched_enable_power_aware=1 service_locator.enable=1 swiotlb=1 androidboot.configfs=true androidboot.usbcontroller=a800000.dwc3 buildvariant=userdebug
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_FLASH_BLOCK_SIZE := 262144 
BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64
# Kernel built from source (kernel/asus/Z01KD_1, cloned by the OFRP workflow
# at kernel/asus/Z01KD_1) instead of the prebuilt stock zImage. This is the
# same source/defconfig the ROM uses (lineage-a11 branch).
TARGET_KERNEL_SOURCE := kernel/asus/Z01KD_1
TARGET_KERNEL_CONFIG := ze554kl-user-sdm660-perf_defconfig

# Bootloader
TARGET_NO_BOOTLOADER := true
TARGET_BOOTLOADER_BOARD_NAME := sdm660

# Platform
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOARD_PLATFORM_GPU := qcom-adreno512

# Hack: prevent anti rollback
PLATFORM_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION := 16.1.0

# Screen Resolution and DPI (xxhdpi)
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_DENSITY := 480

# PBRP's minimal manifest removes platform/external/roboto-fonts and
# platform/external/noto-fonts (see remove-minimal.xml), but build/make still
# generates the AOSP recovery text images whenever TARGET_RECOVERY_UI_SCREEN_WIDTH
# is non-empty - and it defaults to 1080 here because TARGET_SCREEN_DENSITY is
# 480 (xxhdpi). RecoveryImageGenerator then aborts with
# "Can not find the font file Roboto-Regular for language en" and the build
# dies at 83%. TWRP draws its own UI and never uses those PNGs, so leave the
# width empty and the whole recovery_text_res step is skipped.
TARGET_RECOVERY_UI_SCREEN_WIDTH :=

# Recovery
RECOVERY_VARIANT := twrp
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TW_EXCLUDE_DEFAULT_USB_INIT := true

# TWRP Configuration
TW_THEME := portrait_hdpi
# English only: with OrangeFox's extra binaries the image was 520 KB over
# the 32 MiB recovery partition (34,074,624 > 33,554,432 in run 48569383602).
TW_EXTRA_LANGUAGES := false
TW_SCREEN_BLANK_ON_BOOT := true
TW_NO_SCREEN_BLANK := true
TW_INPUT_BLACKLIST := "hbtp_vm"
# toybox (already in the ramdisk for init) instead of the separate toolbox
# binary; saves space and matches twrp-11 defaults.
TW_USE_TOOLBOX := false
# No exFAT FUSE in recovery (SD stays vfat); saves space for the 32 MiB limit.
TW_EXCLUDE_EXFAT := true

TW_INCLUDE_CRYPTO := true
# ROM /data is FBE v1 (ext4 fscrypt, software AES-XTS/CTS; kernel PFK/ICE
# off). Enable the TWRP fscrypt decryption path so recovery can unlock
# credential-encrypted data with the shipped keymaster stack.
TW_INCLUDE_CRYPTO_FBE := true

# OrangeFox (fox_11.0)
OF_AB_DEVICE := 0
OF_KEEP_DM_VERITY := 1
OF_DONT_PATCH_ENCRYPTED_DEVICE := 1
OF_NO_TREBLE_ENCRYPTION := 1
TARGET_HW_DISK_ENCRYPTION := true
# bootable/recovery crypto/fde falls back to device/qcom/common/cryptfs_hw
# when TARGET_CRYPTFS_HW_PATH is unset; this tree has no common tree, and the
# headers live in the synced vendor/qcom/opensource/cryptfs_hw project.
TARGET_CRYPTFS_HW_PATH := vendor/qcom/opensource/cryptfs_hw
TARGET_PROVIDES_KEYMASTER := true
TARGET_KEYMASTER_WAIT_FOR_QSEE := true
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_QCOM_RTC_FIX := true

# Several libraries the recovery binary links directly are not
# recovery_available in the twrp-11 manifest (and libbootctrl is not built
# at all for this non-A/B device), so TARGET_RECOVERY_DEVICE_MODULES cannot
# pull them in. Without them the binary exits at launch ('library "...so"
# not found') and no UI ever starts. They are shipped as prebuilts in
# recovery/root/system/lib64/ instead (from the crDroid ROM build output):
#   android.hardware.boot@1.0.so, android.hardware.boot@1.1.so,
#   libasyncio.so, libcryptfs_hw.so + vendor.qti.hardware.cryptfshw@1.0.so,
#   libandroidicu.so STUB (3 KB assembler no-ops exporting only the 7
#   ucnv_*_android@@LIBANDROIDICU_EXTERNAL_1 symbols libxml2 references;
#   the real ICU chain does not fit and recovery needs no non-UTF8 XML
#   conversion). libicuuc/libicui18n are intentionally not shipped.
# libgui/libui are intentionally NOT shipped: only the optional
# lib-sec-disp secure-display path needs them (dlopen-time, not startup;
# the working orig-kernel recovery also lacks them).
TARGET_RECOVERY_DEVICE_MODULES := \
    libbinder \
    libgui \
    libui \
    qseecomd

TW_RECOVERY_ADDITIONAL_RELINK_FILES := \
    $(PRODUCT_OUT)/system/lib64/libbinder.so \
    $(PRODUCT_OUT)/system/lib64/libgui.so \
    $(PRODUCT_OUT)/system/lib64/libui.so \
    $(PRODUCT_OUT)/system/bin/qseecomd
