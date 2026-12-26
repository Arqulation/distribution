# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

. ${ROOT}/packages/audio/openal-soft/package.mk

PKG_DEPENDS_TARGET+=" dbus"
PKG_CMAKE_OPTS_TARGET+=" -DALSOFT_BACKEND_PIPEWIRE=off \
                         -DALSOFT_BACKEND_PORTAUDIO=off"
