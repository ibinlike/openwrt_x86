#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part1.sh
# Description: OpenWrt DIY script part 1 (Before Update feeds)
#

# Uncomment a feed source
#sed -i 's/^#\(.*helloworld\)/\1/' feeds.conf.default

# Add a feed source

# git clone https://github.com/rufengsuixing/luci-app-adguardhome package/luci-app-adguardhome
sudo rm -rf /usr/share/dotnet
sudo rm -rf /opt/ghc
sudo rm -rf "/usr/local/share/boost"
sudo rm -rf "$AGENT_TOOLSDIRECTORY"


# Append feeds so they cannot override ImmortalWrt packages of the same name.
# Nikki (https://github.com/nikkinikki-org/OpenWrt-nikki) provides luci-app-nikki,
# the nikki init scripts, and mihomo (mihomo-meta by default, mihomo-alpha as an
# alternative). It targets OpenWrt >= 24.10 / firewall4 and builds against
# ImmortalWrt's packages feed (yq, curl, golang). Openwrt-Passwall stays out:
# mihomo does not need it, and prepending that feed would replace ImmortalWrt's
# sing-box with Passwall's.
echo 'src-git timecontrol https://github.com/sirpdboy/luci-app-timecontrol.git' >> feeds.conf.default
echo 'src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main' >> feeds.conf.default

