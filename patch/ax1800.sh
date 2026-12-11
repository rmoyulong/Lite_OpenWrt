cd openwrt

git checkout ba915c2

#给ax1800打补丁
git am $GITHUB_WORKSPACE/patch/ax5/patches/0001-ipq60xx-add-Xiaomi-AX1800.patch
cp -r $GITHUB_WORKSPACE/patch/ax5/overlay/files .