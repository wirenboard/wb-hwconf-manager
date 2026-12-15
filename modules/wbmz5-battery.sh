source "$DATADIR/modules/utils.sh"
source "$DATADIR/modules/axp20x-utils.sh"

# The battery driver probes on boot with the fallback battery from the DTS
# and doesn't see the overlay, rebind it to apply the WBMZ5 battery settings
hook_module_init() {
	axp20x_bat_ps_unbind
	axp20x_bat_ps_bind
}

hook_module_deinit() {
	axp20x_bat_ps_unbind
	axp20x_bat_ps_bind
}
