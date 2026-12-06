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


# luci-app-homeproxy and sing-box come from ImmortalWrt's luci and packages
# feeds. Do not prepend Openwrt-Passwall: its sing-box would replace
# ImmortalWrt's, which is the core homeproxy on 25.12 is built against.
echo 'src-git timecontrol https://github.com/sirpdboy/luci-app-timecontrol.git' >> feeds.conf.default

