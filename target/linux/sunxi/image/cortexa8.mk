# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2013-2016 OpenWrt.org
# Copyright (C) 2016 Yousong Zhou

KERNEL_LOADADDR:=0x40008000

define Device/cubietech_a10-cubieboard
  $(call Device/FitImageGzip)
  DEVICE_VENDOR := Cubietech
  DEVICE_MODEL := Cubieboard
  DEVICE_PACKAGES:=kmod-ata-sunxi kmod-sun4i-emac kmod-rtc-sunxi
  SOC := sun4i
endef
TARGET_DEVICES += cubietech_a10-cubieboard

define Device/haoyu_a10-marsboard
  $(call Device/FitImageGzip)
  DEVICE_VENDOR := HAOYU Electronics
  DEVICE_MODEL := MarsBoard A10
  DEVICE_PACKAGES:=kmod-ata-core kmod-ata-sunxi kmod-sun4i-emac \
	kmod-rtc-sunxi kmod-sound-core kmod-sound-soc-sunxi audio-support
  SUPPORTED_DEVICES += marsboard,a10-marsboard
  SOC := sun4i
endef
TARGET_DEVICES += haoyu_a10-marsboard

define Device/linksprite_a10-pcduino
  $(call Device/FitImageGzip)
  DEVICE_VENDOR := LinkSprite
  DEVICE_MODEL := pcDuino
  DEVICE_PACKAGES:=kmod-sun4i-emac kmod-rtc-sunxi kmod-rtl8192cu
  SOC := sun4i
endef
TARGET_DEVICES += linksprite_a10-pcduino

define Device/nextthing_chip
  DEVICE_VENDOR := NextThing
  DEVICE_MODEL := C.H.I.P.
  DEVICE_PACKAGES:=kmod-rtc-sunxi kmod-rtl8723bs rtl8723bs-firmware \
	rtl8723bu-firmware usbgadget-ncm wpad-basic-mbedtls
  SOC := sun5i-r8
  FILESYSTEMS := squashfs
  KERNEL = kernel-bin | gzip | fit gzip $$(DTS_DIR)/$$(SUNXI_DTS).dtb | \
	pad-to 4096k
  KERNEL_SIZE := 32768k
  KERNEL_INITRAMFS = kernel-bin | gzip | fit gzip $$(DTS_DIR)/$$(SUNXI_DTS).dtb
  BLOCKSIZE := 2048k
  PAGESIZE := 16384
  IMAGES := factory.ubi sysupgrade.bin
  IMAGE/factory.ubi := append-ubi
  IMAGE/sysupgrade.bin := sysupgrade-tar | append-metadata
  ARTIFACTS := spl-nand.bin u-boot.img u-boot-with-spl.bin
  ARTIFACT/spl-nand.bin := sunxi-nand-spl 16
  ARTIFACT/u-boot.img := sunxi-bootloader u-boot.img | pad-to 4096k
  ARTIFACT/u-boot-with-spl.bin := sunxi-bootloader u-boot-with-spl.bin
endef
TARGET_DEVICES += nextthing_chip

define Device/olimex_a10-olinuxino-lime
  $(call Device/FitImageGzip)
  DEVICE_VENDOR := Olimex
  DEVICE_MODEL := A10-OLinuXino-LIME
  DEVICE_PACKAGES:=kmod-ata-sunxi kmod-sun4i-emac kmod-rtc-sunxi
  SOC := sun4i
endef
TARGET_DEVICES += olimex_a10-olinuxino-lime

define Device/olimex_a13-olinuxino
  $(call Device/FitImageGzip)
  DEVICE_VENDOR := Olimex
  DEVICE_MODEL := A13-OLinuXino
  DEVICE_ALT0_VENDOR := Olimex
  DEVICE_ALT0_MODEL := A13-SOM
  DEVICE_PACKAGES:=kmod-rtl8192cu
  SOC := sun5i
endef
TARGET_DEVICES += olimex_a13-olinuxino
