# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2027-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="linux-headers"
PKG_VERSION="7.3.5"
PKG_SHA256="8f293f83d54f0b7b9be56863ebc5e4ea79d73e530b4ae55c572be97ef39f0990"
PKG_LICENSE="GPL-2.0-only"
PKG_SITE="https://www.kernel.org"
PKG_URL="${PKG_SITE}/pub/linux/kernel/v${PKG_VERSION/.*/}.x/linux-${PKG_VERSION}.tar.xz"
PKG_SOURCE_DIR="linux-${PKG_VERSION}"
PKG_DEPENDS_HOST="ccache:host"
PKG_LONGDESC="The kernel headers that userspace is built against, the same for every device."
PKG_TOOLCHAIN="manual"

if [ -n "${KERNEL_TOOLCHAIN}" ]; then
  HEADERS_ARCH=${TARGET_ARCH}
fi

makeinstall_host() {
  make \
    ARCH=${HEADERS_ARCH:-${TARGET_KERNEL_ARCH}} \
    HOSTCC="${TOOLCHAIN}/bin/host-gcc" \
    HOSTCFLAGS="${HOST_CFLAGS}" \
    HOSTLDFLAGS="${HOST_LDFLAGS}" \
    INSTALL_HDR_PATH=${SYSROOT_PREFIX}/usr \
    headers_install
}
