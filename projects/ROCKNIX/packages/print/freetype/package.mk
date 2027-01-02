# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/print/freetype/package.mk

PKG_DEPENDS_TARGET+=" bzip2"
PKG_CONFIGURE_OPTS_TARGET+=" --with-bzip2 \
                             --with-harfbuzz=dynamic \
                             --without-brotli"
