# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/x11/lib/libxcb/package.mk

PKG_CONFIGURE_OPTS_TARGET+=" ac_cv_lib_Xdmcp_XdmcpWrap=no"
