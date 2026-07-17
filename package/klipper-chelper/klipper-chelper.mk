################################################################################
#
# klipper-chelper
#
################################################################################

# Pulls the official Klipper repository directly from GitHub
KLIPPER_CHELPER_VERSION = master
KLIPPER_CHELPER_SITE = $(call github,Klipper3d,klipper,$(KLIPPER_CHELPER_VERSION))
KLIPPER_CHELPER_LICENSE = GPL-3.0
KLIPPER_CHELPER_LICENSE_FILES = COPYING

# Declare dependencies (Requires Python 3 headers to compile its extensions)
KLIPPER_CHELPER_DEPENDENCIES = python3 host-python-cffi

# Compilation Phase (Optimized MIPS Interaptiv Hardware-Tuned Configuration)
define KLIPPER_CHELPER_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) \
		-O3 \
		-mabs=2008 \
		-mfp64 \
		-mtune=interaptiv \
		-ffp-contract=fast \
		-pipe \
		-fomit-frame-pointer \
		-mno-branch-likely \
		-mno-micromips \
		-fno-strict-aliasing \
		-fvisibility=default \
		-flto=auto \
		-I$(STAGING_DIR)/usr/include/python$(PYTHON3_VERSION_MAJOR) \
		$(wildcard $(@D)/klippy/chelper/*.c) \
		-o $(@D)/c_helper.so \
	$(TARGET_LDFLAGS) \
		-shared \
		-fPIC \
		-ftls-model=global-dynamic
endef


# Compilation Phase (Optimized MIPS Interaptiv Hardware-Tuned Configuration)
define KLIPPER_CHELPER_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) \
		-O3 \
		-mabs=2008 \
		-mfp64 \
		-mtune=interaptiv \
		-ffp-contract=fast \
		-pipe \
		-fomit-frame-pointer \
		-mno-branch-likely \
		-mno-micromips \
		-fno-strict-aliasing \
		-fvisibility=default \
		-flto=auto \
		-fno-use-linker-plugin \
		-fwhole-program \
		-I$(STAGING_DIR)/usr/include/python$(PYTHON3_VERSION_MAJOR) \
		$(wildcard $(@D)/klippy/chelper/*.c) \
		-o $(@D)/c_helper.so \
		$(TARGET_LDFLAGS) \
		-shared \
		-fPIC \
		-ftls-model=global-dynamic
endef



# Installation Phase (Puts the optimized library directly into your printer's folder)
define KLIPPER_CHELPER_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/c_helper.so \
		$(TARGET_DIR)/usr/data/CR10SE/klipper/klippy/chelper/c_helper.so
endef

$(eval $(generic-package))
