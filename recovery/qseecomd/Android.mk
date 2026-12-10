LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := qseecomd
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_EXECUTABLES)
LOCAL_SRC_FILES := $(LOCAL_MODULE)

# qseecomd is the stock ASUS 8.1 prebuilt. Its DT_NEEDED libraries
# (libQSEEComAPI, libdrmfs, libcutils, libutils, liblog) are shipped as
# prebuilt .so files under recovery/root/vendor/lib64, not built from source
# in this minimal manifest, so build/make/tools/check_elf_file.py cannot
# resolve them and fails the build with
#   error: DT_NEEDED "libcutils.so" is not specified in shared_libs.
# The binary and its libraries are exactly what the device ships; skip the
# ELF dependency check rather than declare modules that do not exist.
LOCAL_CHECK_ELF_FILES := false

include $(BUILD_PREBUILT)
