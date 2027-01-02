# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

MACHINE_HARDWARE_NAME="${TARGET_ARCH}" . ${ROOT}/packages/rust/rust-std-snapshot/package.mk

PKG_NAME="rust-std-target"
PKG_LONGDESC="rust std library for the target"
PKG_SOURCE_NAME="rust-std-target_${PKG_VERSION}_${ARCH}.tar.xz"
