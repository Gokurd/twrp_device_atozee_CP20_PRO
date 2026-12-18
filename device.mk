LOCAL_PATH := device/atozee/CP20_PRO
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_SHIPPING_API_LEVEL := 33
PRODUCT_TARGET_VNDK_VERSION := 34
PRODUCT_COPY_FILES += $(foreach f,$(wildcard device/atozee/CP20_PRO/prebuilt/modules/*),$(f):$(TARGET_COPY_OUT_RECOVERY)/root/system/vendor/lib/modules/$(notdir $(f)))
