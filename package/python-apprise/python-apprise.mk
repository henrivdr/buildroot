################################################################################
#
# python-apprise
#
################################################################################

PYTHON_APPRISE_VERSION = 1.12.0
PYTHON_APPRISE_SOURCE = apprise-$(PYTHON_APPRISE_VERSION).tar.gz
PYTHON_APPRISE_SITE = https://files.pythonhosted.org/packages/ff/f7/95a52cda9355f32c5db9ef77bac18e85977472d29c555fafd825cf60c309
PYTHON_APPRISE_SETUP_TYPE = setuptools
PYTHON_APPRISE_LICENSE = BSD-2-Clause
PYTHON_APPRISE_LICENSE_FILES = LICENSE
PYTHON_APPRISE_DEPENDENCIES = host-python-babel

$(eval $(python-package))
