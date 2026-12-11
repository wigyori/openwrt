platform_check_image() {
	case "$(board_name)" in
	nextthing,chip)
		nand_do_platform_check "$(board_name)" "$1"
		;;
	*)
		legacy_sdcard_check_image "$1"
		;;
	esac
}

platform_copy_config() {
	local partdev

	case "$(board_name)" in
	nextthing,chip)
		;;
	*)
		if export_partdevice partdev 1; then
			mount -t vfat -o rw,noatime "/dev/$partdev" /mnt
			cp -af "$UPGRADE_BACKUP" "/mnt/$BACKUP_FILE"
			umount /mnt
		fi
		;;
	esac
}

platform_do_upgrade() {
	case "$(board_name)" in
	nextthing,chip)
		nand_do_upgrade "$1"
		;;
	*)
		legacy_sdcard_do_upgrade "$1"
		;;
	esac
}
