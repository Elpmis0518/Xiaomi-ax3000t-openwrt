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

# Keep nlbwmon installed but avoid resetting RouteLink's conntrack counters.
set -e
mkdir -p files/etc/uci-defaults
cat > files/etc/uci-defaults/zzzz-routelink <<'DEFAULTS'
#!/bin/sh
/etc/init.d/nlbwmon disable
# Disable hardware NAT, including the separate MediaTek HNAT mode.
if [ "$(uci -q get 'firewall.@defaults[0].flow_offloading')" = 3 ]; then
    uci -q set 'firewall.@defaults[0].flow_offloading=0'
fi
uci -q set 'firewall.@defaults[0].flow_offloading_hw=0'
uci -q commit firewall
exit 0
DEFAULTS
chmod 755 files/etc/uci-defaults/zzzz-routelink
