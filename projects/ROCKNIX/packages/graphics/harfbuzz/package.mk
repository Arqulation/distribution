# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/graphics/harfbuzz/package.mk

PKG_MESON_OPTS_TARGET+=" -Dgpu_demo=disabled"
