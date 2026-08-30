#!/system/bin/sh

module_path=/sbin/modules
firmware_path=/vendor/firmware/djn_novatek_ts_fw.bin

# Insmod Novatek touch module
insmod $module_path/nova_0flash_mmi.ko
insmod $module_path/utags.ko
insmod $module_path/mmi_annotate.ko
insmod $module_path/mmi_info.ko
insmod $module_path/mmi_sys_temp.ko
insmod $module_path/moto_f_usbnet.ko
insmod $module_path/qpnp_adaptive_charge.ko
insmod $module_path/qpnp-power-on-mmi.ko

sleep 1

# If Novatek sysfs path is active, push firmware update
if [ -d "/sys/class/touchscreen/NVT-ts" ]; then
    echo $firmware_path > /sys/class/touchscreen/NVT-ts/dram 2>/dev/null
    echo 1 > /sys/class/touchscreen/NVT-ts/reset 2>/dev/null
fi

return 0
