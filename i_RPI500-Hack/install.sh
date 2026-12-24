#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Notifications Popup
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS

if [ ! -d "${SCRIPTS}" ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

### You must have privileges to install
sudo -v

if is_hw_rpi;then
	NUMBER=$(echo "$MODEL" | awk '{print $3}')
	if [ "$NUMBER" == "500" ] || [ "${NUMBER:0:1}" == "5" ];then
		clear
		STR="Xorg Hacking on pi500"
		subtitulo
		info "Xorg Hacking is necessary for this model on Debian OS Lite...\n";sleep 2
		DESTX=/etc/X11/Xorg.conf.d
		if [ ! -d "$DESTX" ];then
			sudo mkdir -p "$DESTX"
		fi
		if [ -f "${DESTX}/99-vc4.conf" ];then
			ok "Xorg Hack already applied."
		else
			sudo cp --verbose --force CONF/99-vc4.conf "${DESTX}"/
			warning "The pi 500 will reboot to apply the Xorg hack...\n \
			Back in, to test the Desktop, execute:"
			cli "startx"
			MSG="Seconds before reboot: "
			DELAY=9
			timer
			sudo reboot;exit
		fi
	else
		echo "Your model is not concerned."
	fi
else
	echo "Not a RPI hardware."
fi

ok "All was done for ${ITEM_NAME}"

