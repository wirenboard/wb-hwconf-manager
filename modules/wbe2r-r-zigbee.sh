source "$DATADIR/modules/utils.sh"

# v.2 (CC2652P): RTS high resets the chip and, held for tens of ms, leaves it
# in the bootloader; the floating line catches noise, so hold it low. v.1
# (CC2530): RTS is RESET_N pulled up in the chip, reads high, leave it alone.
# The line is released for wb-cc2652p-flasher, it stays an output.

# RTS is a SoC GPIO or, on WB8.5 MOD1/MOD2, a WBEC GPIO line
zigbee_rts_gpio() {
	if [[ -n "$GPIO_RTS" ]]; then
		echo "$GPIO_RTS"
	elif [[ -n "$WBEC_GPIO_RTS" ]]; then
		wbec_gpio_num "$WBEC_GPIO_RTS"
	else
		return 1
	fi
}

hook_module_init() {
	local gpio
	gpio=$(zigbee_rts_gpio) || return 0
	sysfs_gpio_export $gpio
	sysfs_gpio_direction $gpio in
	if [[ $(sysfs_gpio_get $gpio) == 0 ]]; then
		sysfs_gpio_set $gpio 0
	fi
	sysfs_gpio_unexport $gpio
}

hook_module_deinit() {
	local gpio
	gpio=$(zigbee_rts_gpio) || return 0
	sysfs_gpio_export $gpio
	sysfs_gpio_direction $gpio in
	sysfs_gpio_unexport $gpio
}
