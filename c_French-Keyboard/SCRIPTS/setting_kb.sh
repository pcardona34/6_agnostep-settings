#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

####################################################
### Keyboard: setting a French layout
####################################################

function set_french_layout
{
LG="${LANG:0:2}"
KB=""
KBFR=KB/KBFR
KBFRMAC=KB/KBFRMAC
USER_BIN="$HOME/.local/bin"

if [ ! -d "${USER_BIN}" ];then
    mkdir -p "${USER_BIN}"
fi

if [ "$LG" == "fr" ];then
	if dialog --no-shadow --backtitle "French Environment" \
	 --title "X Keyboard Layout" --yesno \
	"Voulez-vous un clavier français lors de votre session graphique ?" 12 60;then

    	clear
	 	if is_hw_apple;then
       		cp --verbose "$KBFRMAC" "${USER_DIR}/set_kb.sh"
     	else
	    	cp --verbose "$KBFR" "${USER_BIN}/set_kb.sh"
       fi
	fi
fi
}
