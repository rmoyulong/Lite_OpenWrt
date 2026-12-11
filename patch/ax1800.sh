cd openwrt && mkdir -p ./upload 

#给ax1800打补丁
git config --global user.email "mojialin99@qq.com"
git config --global user.name "rmoyulong"

git am $GITHUB_WORKSPACE/patch/ax5/patches/0001-ipq60xx-add-Xiaomi-AX1800.patch
cp -r $GITHUB_WORKSPACE/patch/ax5/overlay/files .

tar -czvfp ./upload/ax5_patch.tar.gz package/boot/uboot-tools/uboot-envtools/files/qualcommax_ipq60xx
tar -rzvfp ./upload/ax5_patch.tar.gz package/firmware/ipq-wifi/Makefile
tar -rzvfp ./upload/ax5_patch.tar.gz package/firmware/ipq-wifi/files/board-xiaomi_ax1800.ipq6018
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/files/arch/arm64/boot/dts/qcom/ipq6000-xiaomi-ax1800.dts
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/image/ipq60xx.mk
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/ipq60xx/base-files/etc/board.d/02_network
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/ipq60xx/base-files/etc/hotplug.d/firmware/11-ath11k-caldata
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/ipq60xx/base-files/etc/init.d/bootcount
tar -rzvfp ./upload/ax5_patch.tar.gz target/linux/qualcommax/ipq60xx/base-files/lib/upgrade/platform.sh
tar -t ./upload/ax5_patch.tar.gz