# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/devel/libtool/package.mk

# ROCKNIX: the host build is in another build root, so it cannot do this for us
pre_make_target() {
  pre_make_host
}
