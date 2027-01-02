# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/graphics/vulkan/vkmark/package.mk

PKG_DEPENDS_TARGET+=" libdrm mesa"
PKG_MESON_OPTS_TARGET+=" -Dkms=true -Dxcb=false"
