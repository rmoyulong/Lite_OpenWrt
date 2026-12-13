#!/bin/bash

#rm -rf package/libs/mbedtls
#rm -rf package/libs/ustream-ssl
#rm -rf package/libs/uclient

#sudo curl -L -o rmoyulong.tar.gz https://github.com/rmoyulong/AX6-Actions_Lede/releases/download/union_package/immortalwrt.tar.gz
#tar zxvfp rmoyulong.tar.gz

echo '添加lwz322的K3屏幕插件'
rm -rf package/lean/luci-app-k3screenctrl
rm -rf feeds/packages/lean/luci-app-k3screenctrl
merge_package 6p https://github.com/MSquach/k3screenctrl  package/lean/luci-app-k3screenctrl luci-app-k3screenctrl
echo '========= K3屏幕插件 加载完成！ ========='

echo '替换lwz322的K3屏幕驱动插件'
rm -rf package/lean/k3screenctrl
rm -rf feeds/packages/phicomm-k3screenctrl
rm -rf feeds/packages/lean/k3screenctrl
merge_package 6p https://github.com/MSquach/k3screenctrl  package/lean/k3screenctrl/ k3screenctrl_build
echo '========= K3屏幕驱动插件 加载完成！ ========='

firmware='69027'
echo '替换无线驱动'
wget -nv https://github.com/yangxu52/Phicomm-k3-Wireless-Firmware/raw/master/brcmfmac4366c-pcie.bin.${firmware} -O package/lean/k3-brcmfmac4366c-firmware/files/lib/firmware/brcm/brcmfmac4366c-pcie.bin
echo '========= 替换无线驱动替换完成！ ========='

#公用函数
source $GITHUB_WORKSPACE/Scripts/functions.sh

./scripts/feeds update -a
./scripts/feeds install -a

rm -rf feeds/luci/applications/luci-app-homeproxy
merge_package main https://github.com/VIKINGYFY/packages package luci-app-homeproxy

rm -rf feeds/luci/applications/luci-app-ssr-plus
git clone https://github.com/stupidloud/helloworld package/helloworld

rm -rf feeds/packages/net/hysteria/*
rm -rf feeds/packages/net/xray-core/*
rm -rf feeds/packages/net/v2ray-core/*
cp -rf package/helloworld/hysteria/* feeds/packages/net/hysteria
cp -rf package/helloworld/xray-core/* feeds/packages/net/xray-core
cp -rf package/helloworld/v2ray-core/* feeds/packages/net/v2ray-core

rm -rf feeds/packages/net/v2ray-geodata
rm -rf package/helloworld/v2ray-geodata
git clone https://github.com/sbwml/v2ray-geodata package/v2ray-geodata

rm -rf feeds/packages/net/sing-box
merge_package main https://github.com/VIKINGYFY/packages  feeds/packages/net sing-box

cd package
$GITHUB_WORKSPACE/Scripts/Packages.sh
$GITHUB_WORKSPACE/Scripts/Handles.sh
