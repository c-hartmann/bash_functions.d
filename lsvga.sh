# vim: filetype=sh
# https://kate-editor.org/2006/02/09/kate-modelines/
# kate: syntax Bash;

function lsvga()
{
	echo [lspci]
	domain=$(lspci | grep VGA | awk '{print $1}')
	lspci -s $domain -k
	echo

	echo [glxinfo]
	glxinfo | sed -n '/Vendor:/,/Memory/p'
	echo

	echo [lspci]
	lspci -vnn -s 03:00.00
	echo

	echo [lshw]
	#lshw 2>/dev/null | sed -n '/*-display/,/resources/p'
	lshw -C display 2>/dev/null
	echo

	#ls /sys/bus/pci/devices/0000\:03\:00.0/
}

