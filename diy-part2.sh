#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#


set -e

ARGON_THEME_REPO=https://github.com/jerrykuku/luci-theme-argon.git
ARGON_THEME_REF=v3.2.0
ARGON_CONFIG_REPO=https://github.com/jerrykuku/luci-app-argon-config.git
ARGON_CONFIG_REF=master

# Modify default IP
sed -i 's/192.168.1.1/192.168.50.1/g' package/base-files/files/bin/config_generate
grep -q '192.168.50.1' package/base-files/files/bin/config_generate || { echo "LAN IP patch failed" >&2; exit 1; }

# Replace ImmortalWrt's bundled Argon with upstream jerrykuku Argon v3.
# The package/feeds/luci/luci-theme-argon symlink keeps pointing at this path.
rm -rf feeds/luci/themes/luci-theme-argon
git clone --depth 1 -b "$ARGON_THEME_REF" "$ARGON_THEME_REPO" feeds/luci/themes/luci-theme-argon
rm -rf package/luci-app-argon-config
git clone --depth 1 -b "$ARGON_CONFIG_REF" "$ARGON_CONFIG_REPO" package/luci-app-argon-config

# Passwall's xray-core builds with the default Go (1.26), but current Xray
# requires Go 1.27 and OpenWrt builds with GOTOOLCHAIN=local. ImmortalWrt's
# own xray-core recipe pins golang1.27/host, so use that one instead.
if [ -d feeds/packages/net/xray-core ]; then
	./scripts/feeds uninstall xray-core
	./scripts/feeds install -p packages xray-core
fi
