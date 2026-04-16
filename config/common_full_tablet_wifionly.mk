# Inherit mobile full common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Inherit common product stuff
$(call inherit-product, vendor/nexus/target/product/common.mk)

# Tablet stuff
TARGET_NO_TELEPHONY := true
