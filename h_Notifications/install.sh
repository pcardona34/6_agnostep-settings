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

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

#################################
STR="Notifications Popup"
subtitulo

### Dunst settings
if [ ! -d "$HOME/.config" ];then
    mkdir -p "$HOME/.config"
fi

if [ -f CONF/dunstrc ];then
	cp --verbose CONF/dunstrc "$HOME/.config/dunstrc"
else
	alert "Dunst conf was not found."
	exit 1
fi

ok "All was done for ${ITEM_NAME}"

