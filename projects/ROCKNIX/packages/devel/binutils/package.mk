# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/devel/binutils/package.mk

PKG_CONFIGURE_OPTS_TARGET+=" --without-zstd"
