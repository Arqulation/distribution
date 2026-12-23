# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/rust/cargo/package.mk

if use_rust_release; then
  PKG_DEPENDS_UNPACK="cargo-snapshot"
  unset -f pre_configure_host configure_host make_host

  makeinstall_host() {
    $(get_build_dir cargo-snapshot)/install.sh --prefix=${TOOLCHAIN} --disable-ldconfig
  }
fi
