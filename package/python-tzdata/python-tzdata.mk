################################################################################
#
# python-tzdata
#
################################################################################

PYTHON_TZDATA_VERSION = 2026.3
PYTHON_TZDATA_SOURCE = tzdata-$(PYTHON_TZDATA_VERSION).tar.gz
PYTHON_TZDATA_SITE = https://files.pythonhosted.org/packages/92/ff/5a28bdfd8c3ebec42564ac7d0e54ca3db65044a9314a97f9564fa7a1e926
PYTHON_TZDATA_SETUP_TYPE = setuptools
PYTHON_TZDATA_LICENSE = Apache-2.0
PYTHON_TZDATA_LICENSE_FILES = LICENSE

$(eval $(python-package))
