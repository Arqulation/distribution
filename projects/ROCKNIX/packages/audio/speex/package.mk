# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/audio/speex/package.mk

PKG_DEPENDS_TARGET+=" libogg speexdsp"
