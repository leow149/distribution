# SPDX-License-Identifier: GPL-2.0
# Copyright (C) 2026-present ROCKNIX (https://github.com/ROCKNIX)

PKG_NAME="a133-suspend-firmware"
PKG_VERSION="1.0"
PKG_ARCH="aarch64"
PKG_LICENSE="GPL-2.0-or-later"
PKG_DEPENDS_TARGET="toolchain gcc-or1k:host"
PKG_LONGDESC="Firmware for the AR100 of the Allwinner A133: turns off the DRAM and most supplies in system suspend."
PKG_TOOLCHAIN="manual"

# Source only, for the DRAM driver: a target dependency would close the loop u-boot -> atf -> this -> u-boot.
PKG_DEPENDS_UNPACK="u-boot"
PKG_NEED_UNPACK="$(get_pkg_directory u-boot)"

make_target() {
  make UBOOT_DIR=$(get_build_dir u-boot) CROSS_COMPILE="${TOOLCHAIN}/bin/or1k-none-elf-"
}

makeinstall_target() {
  mkdir -p ${SYSROOT_PREFIX}/usr/share/${PKG_NAME}
  cp -a sunxi_ar100_fw.h ${SYSROOT_PREFIX}/usr/share/${PKG_NAME}
}
