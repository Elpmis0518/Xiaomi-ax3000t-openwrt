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
echo 'src-git passwall2 https://github.com/Openwrt-Passwall/openwrt-passwall2.git' >>feeds.conf.default

# Build the two plugins against this tree's libraries and kernel modules.
set -eo pipefail
fetch_packages() {
    local repo="$1" rev="$2" depth="$3"
    shift 3
    curl -fsSL --retry 4 "https://codeload.github.com/$repo/tar.gz/$rev" |
        tar -xz -C package --strip-components="$depth" "$@"
}

nikki=2f47af550bc2562f103b4966f494e456b0e0b931
route=c7f25758ced00a5eb6cd5ca92d489f8c6d4456cc
# The packages feed already provides mihomo.
fetch_packages nikkinikki-org/OpenWrt-nikki "$nikki" 1 \
    "OpenWrt-nikki-$nikki/nikki" "OpenWrt-nikki-$nikki/luci-app-nikki"
fetch_packages tsix2019/RouteLink "$route" 2 \
    "RouteLink-$route/openwrt/routelinkd" "RouteLink-$route/openwrt/luci-app-routelink"
