# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

# rust-std-snapshot picks the library for the build machine, we need the target's
MACHINE_HARDWARE_NAME="${TARGET_ARCH}"
. ${ROOT}/packages/rust/rust-std-snapshot/package.mk
MACHINE_HARDWARE_NAME="$(uname -m)"

PKG_NAME="rust-std-target"
PKG_LONGDESC="rust std library for the target"
PKG_SOURCE_NAME="rust-std-target_${PKG_VERSION}_${ARCH}.tar.xz"
