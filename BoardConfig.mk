#
# Copyright (C) 2016 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# inherit from common msm8976-common
-include device/samsung/msm8976-common/BoardConfigCommon.mk

DEVICE_PATH := device/samsung/gts210velte

# Assert
TARGET_OTA_ASSERT_DEVICE := gts210velte

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml

# Kernel
TARGET_KERNEL_CONFIG := \
    gki_defconfig \
    gts210velte_gki.fragment \
    gts210velte_bringup_trim.fragment
TARGET_KERNEL_DTB := qcom/msm8976-samsung-gts210velte.dtb

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop

# Soong Namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)/RemovePackages

# inherit from the proprietary version
-include vendor/samsung/gts210velte/BoardConfigVendor.mk
