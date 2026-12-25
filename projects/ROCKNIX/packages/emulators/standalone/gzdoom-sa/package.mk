# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2024-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="gzdoom-sa"
PKG_VERSION="g4.14.2"
PKG_SHA256="2c4fbb0c5b06787c8a2ade9fbbbe2fa5eaa7c49cf7f62a73627c381f8f890156"
PKG_LICENSE="GPL-3.0-or-later"
PKG_SITE="https://github.com/ZDoom/gzdoom"
PKG_URL="${PKG_SITE}/archive/refs/tags/${PKG_VERSION}.tar.gz"
PKG_DEPENDS_HOST="toolchain:host SDL2:host zmusic:host libvpx:host libwebp:host"
PKG_DEPENDS_TARGET="toolchain gzdoom-sa:host SDL2 zmusic libvpx libwebp"
PKG_LONGDESC="GZDoom is a modder-friendly OpenGL and Vulkan source port based on the DOOM engine"
PKG_TOOLCHAIN="cmake-make"

pre_configure_host() {
  unset HOST_CMAKE_OPTS
  PKG_CMAKE_OPTS_HOST="-DZMUSIC_LIBRARIES=${TOOLCHAIN}/usr/lib/libzmusic.so \
                       -DZMUSIC_INCLUDE_DIR=${TOOLCHAIN}/usr/include \
                       -DNO_GTK=ON \
                       -DHAVE_VULKAN=OFF \
                       -DHAVE_GLES2=OFF"
}

pre_configure_target() {
  PKG_CMAKE_OPTS_TARGET="-DCMAKE_BUILD_TYPE=Release \
                         -DFORCE_CROSSCOMPILE=ON \
                         -DIMPORT_EXECUTABLES=${TOOLCHAIN}/lib/gzdoom-sa/ImportExecutables.cmake \
                         -DZMUSIC_LIBRARIES=${SYSROOT_PREFIX}/usr/lib/libzmusic.so \
                         -DZMUSIC_INCLUDE_DIR=${SYSROOT_PREFIX}/usr/include \
                         -DNO_GTK=ON \
                         -DHAVE_GLES2=ON"

  ### Enable vulkan support on devices that have it available.
  if [ "${VULKAN_SUPPORT}" = "yes" ]; then
    PKG_CMAKE_OPTS_TARGET+=" -DHAVE_VULKAN=ON"
  else
    PKG_CMAKE_OPTS_TARGET+=" -DHAVE_VULKAN=OFF"
  fi
}

makeinstall_host() {
  # The target build runs these tools. Keep them in the toolchain, because the
  # build folder may be gone when a device needs its own target build.
  local tools="${TOOLCHAIN}/lib/gzdoom-sa"
  mkdir -p ${tools}
    cp -a tools/lemon/lemon tools/lemon/lempar.c ${tools}
    cp -a tools/re2c/re2c tools/zipdir/zipdir ${tools}
    sed -E "s#\"[^\"]*/(lemon|re2c|zipdir)\"#\"${tools}/\1\"#" ImportExecutables.cmake > ${tools}/ImportExecutables.cmake
}

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/bin
    cp -a ${PKG_BUILD}/.${TARGET_NAME}/gzdoom ${INSTALL}/usr/bin
    cp -a ${PKG_DIR}/scripts/start_gzdoom.sh ${INSTALL}/usr/bin

  mkdir -p ${INSTALL}/usr/config/gzdoom
    cp -a ${PKG_DIR}/config/* ${INSTALL}/usr/config/gzdoom
    cp -a ${PKG_BUILD}/.${TARGET_NAME}/*.pk3 ${INSTALL}/usr/config/gzdoom
    cp -a ${PKG_BUILD}/.${TARGET_NAME}/soundfonts ${INSTALL}/usr/config/gzdoom
    cp -a ${PKG_BUILD}/.${TARGET_NAME}/fm_banks ${INSTALL}/usr/config/gzdoom
}
