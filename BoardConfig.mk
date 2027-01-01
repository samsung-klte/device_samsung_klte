# Copyright (C) 2014-2016 The CyanogenMod Project
# Copyright (C) 2021 The LineageOS Project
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

# inherit from common
include device/samsung/msm8974-common/BoardConfig.mk

DEVICE_PATH := device/samsung/klte

# Bluetooth
$(call soong_config_set,brcm_libbt,custom_bt_config,//device/samsung/klte:vnd_klte.txt)
BOARD_HAVE_SAMSUNG_BLUETOOTH := true

# Build Fingerprint
BUILD_FINGERPRINT := samsung/kltexx/klte:6.0.1/MMB29M/G900FXXU1CSA1:user/release-keys

# Kernel
TARGET_KERNEL_CONFIG := lineage_klte_pn547_defconfig
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/zImage
TARGET_PREBUILT_DT := $(DEVICE_PATH)/prebuilt/dt.img

# Init
TARGET_INIT_VENDOR_LIB := //$(DEVICE_PATH):libinit_klte
TARGET_RECOVERY_DEVICE_MODULES := libinit_klte

# Manifests
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# OTA
TARGET_OTA_ASSERT_DEVICE := klte,klteacg,klteatt,kltecan,kltelra,kltetmo,klteub,klteusc,kltevzw,klteaio,kltetfnvzw,kltexx

# Partition
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 2411724800		# Dont change it
BOARD_USERDATAIMAGE_PARTITION_SIZE := 12507380736	# Dont change it

# Recovery
BOARD_CUSTOM_RECOVERY_KEYMAPPING := ../../$(DEVICE_PATH)/recovery/recovery_keys.c

# NFC
include $(COMMON_PATH)/nfc/pn547/board.mk

# inherit from the proprietary version
include vendor/samsung/kltexx/BoardConfigVendor.mk

# inherit from the proprietary version
include vendor/samsung/msm8974-common/BoardConfigVendor.mk

# Bionic: pass shim libs and SDK version overrides to linker
_empty :=
_space := $(_empty) $(_empty)
$(call soong_config_set,bionic,ld_shim_libs,"$(subst $(_space),:,$(strip $(TARGET_LD_SHIM_LIBS)))")
$(call soong_config_set,bionic,sdk_version_overrides,"$(strip $(TARGET_PROCESS_SDK_VERSION_OVERRIDE))")
