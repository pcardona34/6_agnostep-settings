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
### X Session
################################

################################
### VARS
SCRIPTS=../../../SCRIPTS

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

##############################################
### X session
clear
STR="Graphic Session"
subtitulo

### Backup of existing configs
for CONF in xinitrc xsession xprofile
do
	if [ -f "$HOME/.${CONF}" ];then
		printf "Backup of ${CONF}: "
    		    timestamp=$(date +'%Y-%m-%d_%H-%M-%S');
    			cp "$HOME/.${CONF}" "${HOME}/_${CONF}_${timestamp}.BACKUP"
    			green "done"
    			printf ".\n"
	fi
done

if [ -f COMMONSET/_xinitrc ];then
    cp --verbose COMMONSET/_xinitrc "$HOME/.xinitrc"
    cp --verbose "$HOME/.xinitrc" "$HOME/.xsession"
    ok "Done"
    sleep 1
else
    alert "The X session template was not found."
    exit 1
fi

if [ -f COMMONSET/_xprofile ];then
    cp --verbose COMMONSET/_xprofile "$HOME/.xprofile"
    ok "Done"
    sleep 1
fi

info "All was done for ${ITEM_NAME}."

