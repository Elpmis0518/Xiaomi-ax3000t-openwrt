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

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

# Add RouteLink router plugin (routelinkd + luci-app-routelink)
git clone --depth=1 https://github.com/tsix2019/RouteLink.git /tmp/RouteLink
rm -rf package/routelinkd package/luci-app-routelink
cp -a /tmp/RouteLink/openwrt/routelinkd package/
cp -a /tmp/RouteLink/openwrt/luci-app-routelink package/
rm -rf /tmp/RouteLink
