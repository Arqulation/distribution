# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/addons/addon-depends/system-tools-depends/file/package.mk

PKG_DEPENDS_TARGET+=" bzip2 xz zstd"
