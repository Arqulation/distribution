# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/rust/rust/package.mk

# ROCKNIX: the official release is the same version we would compile
if use_rust_release; then
  PKG_URL=""
  PKG_SKIP_PATCHES="yes"
  PKG_DEPENDS_UNPACK="rustc-snapshot rust-std-snapshot rust-std-target"
  unset -f pre_configure_host make_host

  configure_host() {
    mkdir -p ${PKG_BUILD}/cargo_home
    cat >${PKG_BUILD}/cargo_home/config.toml <<END
[target.${RUST_TARGET}]
linker = "${TARGET_PREFIX}gcc"

[target.${RUST_HOST}]
linker = "${CC}"
rustflags = ["-C", "link-arg=-Wl,-rpath,${TOOLCHAIN}/lib"]
END
  }

  makeinstall_host() {
    rm -rf ${TOOLCHAIN}/lib/rustlib
    for component in ${PKG_DEPENDS_UNPACK}; do
      $(get_build_dir ${component})/install.sh --prefix=${TOOLCHAIN} --disable-ldconfig
    done
  }
fi

# ROCKNIX: our cargo packages read the linker setup from the toolchain cargo home
post_configure_host() {
  mkdir -p ${TOOLCHAIN}/cargo_home
    cp -a ${PKG_BUILD}/cargo_home/config.toml ${TOOLCHAIN}/cargo_home
}
