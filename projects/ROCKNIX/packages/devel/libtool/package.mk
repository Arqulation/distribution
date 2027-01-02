# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/devel/libtool/package.mk

# the host build is in another build root
pre_make_target() {
  pre_make_host
}
