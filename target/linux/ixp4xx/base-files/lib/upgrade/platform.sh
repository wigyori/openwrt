# SPDX-License-Identifier: GPL-2.0-or-later

REQUIRE_IMAGE_METADATA=1

platform_check_image() {
	local board=$(board_name)

	case "$board" in
	ligowave,lgo2agn)
		# zImage magic at offset 0x24
		[ "$( (get_image "$1" | dd bs=4 skip=9 count=1 | \
			hexdump -v -n 4 -e '1/1 "%02x"') 2>/dev/null)" = "016f2818" ] && return 0
		echo "Invalid image: no kernel (zImage) at the start."
		return 1
		;;
	netgear,wg302v1)
		return 0
		;;
	esac

	echo "Sysupgrade is not yet supported on $board."
	return 1
}

platform_do_upgrade() {
	local board=$(board_name)

	case "$board" in
	ligowave,lgo2agn)
		# Kernel padded to the size of the kernel partition, then the rootfs
		PART_NAME=kernel:rootfs
		default_do_upgrade "$1"
		;;
	netgear,wg302v1)
		PART_NAME=rootfs
		default_do_upgrade "$1"
		;;
	esac
}
