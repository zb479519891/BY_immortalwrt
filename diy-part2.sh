#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate

# 临时禁用 mihomo 的 UPX 压缩，避免因 host/bin/upx 缺失导致编译失败
sed -i '\|$(STAGING_DIR_HOST)/bin/upx --lzma --best|d' feeds/helloworld/mihomo/Makefile

# shadowsocks-rust: the current OpenWrt cargo-vendor generator produces a
# reproducible vendor archive with this hash from the verified v1.24.0 source.
# The upstream PKG_VENDOR_HASH is intentionally left untouched.
SS_RUST_MK="feeds/packages/net/shadowsocks-rust/Makefile"
if [ -f "$SS_RUST_MK" ]; then
  if grep -q '^PKG_HASH:=27ab5b2afac5dbd037e08767efada6ca38a6a64e72ce05358f7ca7fe9e4ca895$' "$SS_RUST_MK"; then
    sed -i 's/^PKG_HASH:=27ab5b2afac5dbd037e08767efada6ca38a6a64e72ce05358f7ca7fe9e4ca895$/PKG_HASH:=542396b6facd6af130920fe792a57df2c6d8be08e5eadcf5e87806ee4d6c30f9/' "$SS_RUST_MK"
    echo "Updated shadowsocks-rust vendor archive PKG_HASH for current generator"
  fi
fi
