# NexusOS Versioning
PRODUCT_VERSION_MAJOR := 17
PRODUCT_VERSION_MINOR := 0

NEXUS_BUILD_TYPE ?= UNOFFICIAL

# Get current UTC date components
NEXUS_DATE_YEAR := $(shell date -u +%Y)
NEXUS_DATE_MONTH := $(shell date -u +%m)
NEXUS_DATE_DAY := $(shell date -u +%d)
NEXUS_DATE_HOUR := $(shell date -u +%H)
NEXUS_DATE_MINUTE := $(shell date -u +%M)

# Final build date in YYYYMMDD-HHMM format
NEXUS_BUILD_DATE := $(NEXUS_DATE_YEAR)$(NEXUS_DATE_MONTH)$(NEXUS_DATE_DAY)-$(NEXUS_DATE_HOUR)$(NEXUS_DATE_MINUTE)

# Target product short name
TARGET_PRODUCT_SHORT := $(subst nexus_,,$(NEXUS_BUILD))

# OFFICIAL device check
ifeq ($(NEXUS_BUILD_TYPE), OFFICIAL)
  NEXUS_OFFICIAL_LIST := $(shell cat vendor/nexus/nexus.devices)
  ifeq ($(filter $(NEXUS_BUILD), $(NEXUS_OFFICIAL_LIST)), $(NEXUS_BUILD))
    IS_OFFICIAL := true
    NEXUS_BUILD_TYPE := OFFICIAL
  endif
  ifneq ($(IS_OFFICIAL), true)
    NEXUS_BUILD_TYPE := UNOFFICIAL
    $(error Device is not official "$(NEXUS_BUILD)")
  endif
endif

# Extra version suffix if unofficial
ifeq ($(NEXUS_BUILD_TYPE), UNOFFICIAL)
  ifneq ($(TARGET_UNOFFICIAL_BUILD_ID),)
    NEXUS_EXTRAVERSION := -$(TARGET_UNOFFICIAL_BUILD_ID)
  endif
endif

# Complete version suffix
NEXUS_VERSION_SUFFIX := $(NEXUS_BUILD_DATE)-$(NEXUS_BUILD_TYPE)$(NEXUS_EXTRAVERSION)-$(NEXUS_BUILD)

# Internal and Display versions
NEXUS_VERSION := $(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(NEXUS_VERSION_SUFFIX)
NEXUS_MODVERSION := $(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(NEXUS_BUILD_TYPE)-$(NEXUS_BUILD)
NEXUS_DISPLAY_VERSION := NexusOS-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(NEXUS_BUILD_TYPE)
NEXUS_FINGERPRINT := NexusOS/$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)/$(TARGET_PRODUCT_SHORT)/$(NEXUS_BUILD_DATE)

# NexusOS Version Props
PRODUCT_PRODUCT_PROPERTIES += \
    ro.nexus.version=$(NEXUS_VERSION) \
    ro.nexus.modversion=$(NEXUS_MODVERSION) \
    ro.nexus.display.version=$(NEXUS_DISPLAY_VERSION) \
    ro.nexus.build.date=$(NEXUS_BUILD_DATE) \
    ro.nexus.build.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.nexus.releasetype=$(NEXUS_BUILD_TYPE) \
    ro.nexus.fingerprint=$(NEXUS_FINGERPRINT) \
    ro.nexus.device=$(NEXUS_BUILD)
