# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/addons/addon-depends/chrome-depends/cups/package.mk

PKG_DEPENDS_TARGET+=" dbus libusb systemd"
