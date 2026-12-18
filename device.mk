LOCAL_PATH := device/atozee/CP20_PRO

PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_SHIPPING_API_LEVEL := 33
PRODUCT_TARGET_VNDK_VERSION := 34

# Kernel modules for recovery.
# They must land in system/vendor, not vendor: in the recovery
# ramdisk /vendor is a symlink to /system/vendor, and copying
# into root/vendor breaks ramdisk creation.
RECOVERY_MODULES_PATH := $(TARGET_COPY_OUT_RECOVERY)/root/system/vendor/lib/modules
RECOVERY_MODULE_FILES := $(wildcard $(LOCAL_PATH)/prebuilt/modules/*.ko) \
    $(LOCAL_PATH)/prebuilt/modules/modules.alias \
    $(LOCAL_PATH)/prebuilt/modules/modules.dep \
    $(LOCAL_PATH)/prebuilt/modules/modules.load \
    $(LOCAL_PATH)/prebuilt/modules/modules.load.recovery \
    $(LOCAL_PATH)/prebuilt/modules/modules.softdep

PRODUCT_COPY_FILES += $(foreach f,$(RECOVERY_MODULE_FILES),$(f):$(RECOVERY_MODULES_PATH)/$(notdir $(f)))
